// Tes Firestore Security Rules Bantu Kita.
// Jalankan dari folder ini: `npm install` lalu `npm test`
// (butuh Java 21+ untuk Firebase Emulator).
import { readFileSync } from 'node:fs';
import { after, before, beforeEach, describe, test } from 'node:test';
import {
  assertFails,
  assertSucceeds,
  initializeTestEnvironment,
} from '@firebase/rules-unit-testing';
import {
  arrayUnion,
  doc,
  getDoc,
  increment,
  setDoc,
  updateDoc,
  writeBatch,
} from 'firebase/firestore';

let env;

before(async () => {
  env = await initializeTestEnvironment({
    projectId: 'demo-bantukita',
    firestore: { rules: readFileSync('../firestore.rules', 'utf8') },
  });
});

after(() => env.cleanup());

const db = (uid) =>
  uid
    ? env.authenticatedContext(uid).firestore()
    : env.unauthenticatedContext().firestore();

// Isi data awal tanpa melewati rules.
const seed = (path, data) =>
  env.withSecurityRulesDisabled((ctx) => setDoc(doc(ctx.firestore(), path), data));

const newUser = (overrides = {}) => ({
  name: 'Ani',
  email: 'ani@example.com',
  phone: '081234567890',
  role: 'donor',
  walletBalance: 0,
  settings: { lang: 'id', darkMode: false, anonDefault: false },
  ...overrides,
});

beforeEach(async () => {
  await env.clearFirestore();
  await seed('users/ani', newUser({ walletBalance: 50000 }));
  await seed('users/budi', newUser({ name: 'Budi', email: 'budi@example.com' }));
  await seed('orphanages/panti1', { name: 'Panti Sejahtera', ownerUid: 'budi', verified: true });
  await seed('campaigns/c1', {
    title: 'Renovasi Kelas', organizerId: 'budi', collected: 0, donorCount: 0, target: 1000000,
  });
  await seed('needs/n1', { orphanageId: 'panti1', title: 'Minyak', collectedQty: 0, targetQty: 10 });
  await seed('donations/d1', {
    userId: 'ani', targetType: 'campaign', targetId: 'c1', amount: 25000,
    isAnonymous: false, method: 'qris', status: 'pending',
  });
});

describe('users & profiles', () => {
  test('tidak login tidak bisa membaca users', async () => {
    await assertFails(getDoc(doc(db(null), 'users/ani')));
  });

  test('pemilik bisa membaca, orang lain tidak', async () => {
    await assertSucceeds(getDoc(doc(db('ani'), 'users/ani')));
    await assertFails(getDoc(doc(db('budi'), 'users/ani')));
  });

  test('daftar akun baru dengan saldo 0', async () => {
    await assertSucceeds(setDoc(doc(db('cici'), 'users/cici'), newUser()));
    await assertFails(setDoc(doc(db('dodi'), 'users/dodi'), newUser({ walletBalance: 999 })));
  });

  test('ubah nama & role boleh, ubah email tidak', async () => {
    await assertSucceeds(updateDoc(doc(db('ani'), 'users/ani'), { name: 'Ani S', role: 'orphanage' }));
    await assertFails(updateDoc(doc(db('ani'), 'users/ani'), { email: 'x@example.com' }));
    await assertFails(updateDoc(doc(db('ani'), 'users/ani'), { role: 'admin' }));
  });

  test('saldo tidak bisa diubah langsung', async () => {
    await assertFails(updateDoc(doc(db('ani'), 'users/ani'), { walletBalance: 9999999 }));
  });

  test('profil publik bisa dibaca user login, ditulis pemilik saja', async () => {
    await seed('profiles/ani', { name: 'Ani', role: 'donor' });
    await assertSucceeds(getDoc(doc(db('budi'), 'profiles/ani')));
    await assertFails(setDoc(doc(db('budi'), 'profiles/ani'), { name: 'Hacked', role: 'donor' }));
  });
});

describe('dompet', () => {
  test('top up: saldo + transaksi dalam satu batch', async () => {
    const a = db('ani');
    const b = writeBatch(a);
    b.set(doc(a, 'wallet_transactions/t1'), { userId: 'ani', type: 'topup', amount: 10000 });
    b.update(doc(a, 'users/ani'), { walletBalance: 60000, lastWalletTxId: 't1' });
    await assertSucceeds(b.commit());
  });

  test('top up dengan nominal tidak cocok ditolak', async () => {
    const a = db('ani');
    const b = writeBatch(a);
    b.set(doc(a, 'wallet_transactions/t1'), { userId: 'ani', type: 'topup', amount: 10000 });
    b.update(doc(a, 'users/ani'), { walletBalance: 999999, lastWalletTxId: 't1' });
    await assertFails(b.commit());
  });

  test('transaksi tanpa perubahan saldo ditolak', async () => {
    await assertFails(setDoc(doc(db('ani'), 'wallet_transactions/t1'), {
      userId: 'ani', type: 'topup', amount: 10000,
    }));
  });

  test('saldo tidak boleh minus', async () => {
    const a = db('ani');
    const b = writeBatch(a);
    b.set(doc(a, 'wallet_transactions/t1'), { userId: 'ani', type: 'donation', amount: 70000 });
    b.update(doc(a, 'users/ani'), { walletBalance: -20000, lastWalletTxId: 't1' });
    await assertFails(b.commit());
  });
});

describe('donasi', () => {
  test('buat donasi pending milik sendiri', async () => {
    await assertSucceeds(setDoc(doc(db('ani'), 'donations/d2'), {
      userId: 'ani', targetType: 'campaign', targetId: 'c1', amount: 50000,
      isAnonymous: true, method: 'qris', status: 'pending',
    }));
  });

  test('tidak bisa membuat donasi langsung lunas atau atas nama orang lain', async () => {
    const base = {
      targetType: 'campaign', targetId: 'c1', amount: 50000, isAnonymous: false, method: 'qris',
    };
    await assertFails(setDoc(doc(db('ani'), 'donations/d2'), { ...base, userId: 'ani', status: 'paid' }));
    await assertFails(setDoc(doc(db('ani'), 'donations/d3'), { ...base, userId: 'budi', status: 'pending' }));
  });

  test('lunas + tambah dana terkumpul kampanye dalam satu batch', async () => {
    const a = db('ani');
    const b = writeBatch(a);
    b.update(doc(a, 'donations/d1'), { status: 'paid' });
    b.update(doc(a, 'campaigns/c1'), {
      collected: increment(25000), donorCount: increment(1), lastDonationId: 'd1',
    });
    await assertSucceeds(b.commit());
  });

  test('menambah dana terkumpul tanpa donasi lunas ditolak', async () => {
    await assertFails(updateDoc(doc(db('ani'), 'campaigns/c1'), {
      collected: increment(25000), donorCount: increment(1), lastDonationId: 'd1',
    }));
  });

  test('nominal dana terkumpul harus sama dengan donasi', async () => {
    const a = db('ani');
    const b = writeBatch(a);
    b.update(doc(a, 'donations/d1'), { status: 'paid' });
    b.update(doc(a, 'campaigns/c1'), {
      collected: increment(9999999), donorCount: increment(1), lastDonationId: 'd1',
    });
    await assertFails(b.commit());
  });

  test('bayar pakai dompet: donasi lunas, saldo berkurang, kampanye bertambah', async () => {
    await seed('donations/d2', {
      userId: 'ani', targetType: 'campaign', targetId: 'c1', amount: 20000,
      isAnonymous: false, method: 'wallet', status: 'pending',
    });
    const a = db('ani');
    const b = writeBatch(a);
    b.update(doc(a, 'donations/d2'), { status: 'paid' });
    b.set(doc(a, 'wallet_transactions/t1'), { userId: 'ani', type: 'donation', amount: 20000 });
    b.update(doc(a, 'users/ani'), { walletBalance: 30000, lastWalletTxId: 't1' });
    b.update(doc(a, 'campaigns/c1'), {
      collected: increment(20000), donorCount: increment(1), lastDonationId: 'd2',
    });
    await assertSucceeds(b.commit());
  });

  test('donasi pending orang lain tidak bisa dibaca, yang lunas bisa', async () => {
    await assertFails(getDoc(doc(db('budi'), 'donations/d1')));
    await seed('donations/d9', {
      userId: 'ani', targetType: 'campaign', targetId: 'c1', amount: 1, status: 'paid',
    });
    await assertSucceeds(getDoc(doc(db('budi'), 'donations/d9')));
  });

  test('penyelenggara bisa mengubah judul, bukan dana terkumpul', async () => {
    await assertSucceeds(updateDoc(doc(db('budi'), 'campaigns/c1'), { title: 'Baru' }));
    await assertFails(updateDoc(doc(db('budi'), 'campaigns/c1'), { collected: 999 }));
    await assertFails(updateDoc(doc(db('ani'), 'campaigns/c1'), { title: 'Hacked' }));
  });
});

describe('panti asuhan', () => {
  test('pemilik panti bisa posting, orang lain tidak', async () => {
    const post = { orphanageId: 'panti1', type: 'post', description: 'Kegiatan' };
    await assertSucceeds(setDoc(doc(db('budi'), 'posts/p1'), post));
    await assertFails(setDoc(doc(db('ani'), 'posts/p2'), post));
  });

  test('panti baru tidak bisa langsung terverifikasi', async () => {
    await assertSucceeds(setDoc(doc(db('ani'), 'orphanages/panti2'), {
      name: 'Panti Ani', ownerUid: 'ani', verified: false,
    }));
    await assertFails(setDoc(doc(db('ani'), 'orphanages/panti3'), {
      name: 'Panti Palsu', ownerUid: 'ani', verified: true,
    }));
    await assertFails(updateDoc(doc(db('budi'), 'orphanages/panti1'), { verified: false, ownerUid: 'ani' }));
  });

  test('pemilik panti bisa menambah kebutuhan', async () => {
    await assertSucceeds(setDoc(doc(db('budi'), 'needs/n2'), {
      orphanageId: 'panti1', title: 'Beras', collectedQty: 0, targetQty: 50,
    }));
    await assertFails(setDoc(doc(db('ani'), 'needs/n3'), {
      orphanageId: 'panti1', title: 'Palsu', collectedQty: 0, targetQty: 5,
    }));
  });

  test('pencairan dana hanya oleh penyelenggara kampanye', async () => {
    const d = { campaignId: 'c1', amount: 100000, description: 'Tahap 1' };
    await assertSucceeds(setDoc(doc(db('budi'), 'disbursements/x1'), d));
    await assertFails(setDoc(doc(db('ani'), 'disbursements/x2'), d));
  });
});

describe('chat & notifikasi', () => {
  beforeEach(async () => {
    await seed('chats/ch1', { type: 'direct', members: ['ani', 'budi'], title: '' });
    await seed('chats/g1', { type: 'community', members: ['budi'], title: 'Relawan' });
  });

  test('anggota bisa kirim pesan, bukan anggota tidak', async () => {
    const msg = (uid) => ({ senderId: uid, text: 'Halo', readBy: [uid] });
    await assertSucceeds(setDoc(doc(db('ani'), 'chats/ch1/messages/m1'), msg('ani')));
    await assertFails(setDoc(doc(db('cici'), 'chats/ch1/messages/m2'), msg('cici')));
    await assertFails(setDoc(doc(db('ani'), 'chats/ch1/messages/m3'), msg('budi')));
  });

  test('bukan anggota tidak bisa membaca chat langsung', async () => {
    await assertFails(getDoc(doc(db('cici'), 'chats/ch1')));
    await assertSucceeds(getDoc(doc(db('cici'), 'chats/g1')));
  });

  test('gabung grup komunitas hanya menambahkan diri sendiri', async () => {
    await assertSucceeds(updateDoc(doc(db('ani'), 'chats/g1'), { members: arrayUnion('ani') }));
    await assertFails(updateDoc(doc(db('cici'), 'chats/g1'), { members: arrayUnion('cici', 'dodi') }));
  });

  test('tandai pesan dibaca', async () => {
    await seed('chats/ch1/messages/m1', { senderId: 'budi', text: 'Hai', readBy: ['budi'] });
    await assertSucceeds(updateDoc(doc(db('ani'), 'chats/ch1/messages/m1'), { readBy: arrayUnion('ani') }));
    await assertFails(updateDoc(doc(db('ani'), 'chats/ch1/messages/m1'), { text: 'diubah' }));
  });

  test('notifikasi hanya bisa dibaca penerimanya', async () => {
    await assertSucceeds(setDoc(doc(db('budi'), 'notifications/nt1'), {
      userId: 'ani', type: 'donation', title: 'Donasi', body: 'Berhasil', read: false,
    }));
    await assertSucceeds(getDoc(doc(db('ani'), 'notifications/nt1')));
    await assertFails(getDoc(doc(db('budi'), 'notifications/nt1')));
    await assertSucceeds(updateDoc(doc(db('ani'), 'notifications/nt1'), { read: true }));
    await assertFails(updateDoc(doc(db('ani'), 'notifications/nt1'), { title: 'Diubah' }));
  });

  test('koleksi yang tidak terdaftar ditolak', async () => {
    await assertFails(setDoc(doc(db('ani'), 'random/x'), { a: 1 }));
  });
});
