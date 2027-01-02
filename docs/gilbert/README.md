# Gilbert - Panti Asuhan & Transparansi Dana (Bantu Kita)

## Yang diimplementasikan

- Firestore: orphanages, needs, posts, disbursements, activity_reports, sesuai kontrak PDF.
- Pendaftaran profil oleh akun mode Panti Asuhan; ownerUid berasal dari Firebase Auth, verified false.
- Profil, postingan, kebutuhan dan progress dari Firestore. Menu tambah hanya muncul kepada pemilik.
- Tambah postingan/kebutuhan dengan foto opsional JPEG/PNG, konfirmasi foto aman; foto dikompresi menjadi JPEG dan disimpan sebagai Base64 di Firestore (revisi Spark).
- Lokasi: permission GPS, jarak garis lurus dengan geolocator, daftar diurutkan; jika tidak ada permission tetap dapat membuka daftar.
- Transparansi: collected/donorCount dari campaigns, pencairan dan sisa dana dari disbursements, laporan dari activity_reports.
- Pengelola kampanye dapat mencatat pencairan/bukti foto dan membuat laporan. Tidak melakukan transfer uang.
- Riwayat donatur dan doa dari donations paid, anonimitas dihormati di UI. Agar aman di produksi perlu projection publik dari Matthew.
- Seed data demo secara manual dari profil panti (satu post dan satu need). Tidak menulis data otomatis kecuali user menekan tombol dan menyetujui konfirmasi.

## Setup
1. Pastikan branch aktif gilbert, bukan main.
2. Gunakan Firebase kelompok bantukita-mmp2026, jangan buat Firebase berbeda.
3. Minta Vincent mengirim ulang google-services.json (masuk android/app), firebase_options.dart (masuk lib), GoogleService-Info.plist (masuk ios/Runner untuk iOS). Jangan commit tiga file tersebut.
4. flutter pub add geolocator image
   Dependency firebase_storage dari versi lama boleh tetap ada untuk kompatibilitas tim, tetapi fitur Gilbert tidak menggunakannya.
5. flutter pub get
6. flutter test test/gilbert_models_test.dart test/gilbert_photo_test.dart
7. flutter analyze
8. flutter run

Project kelompok saat ini menggunakan paket Spark dan Storage tidak aktif. Atas keputusan pengguna, foto baru disimpan di Firestore seperti foto profil Vincent. Tidak perlu upgrade Blaze. Perubahan ini berbeda dari rencana Firebase Storage dalam PDF awal, sehingga perlu didokumentasikan dan disepakati dengan tim/dosen. Maksimal satu foto per dokumen, format JPEG terkompresi, Base64 <= 560.000 karakter. Batas dokumen Firestore 1 MiB; jangan gunakan metode ini untuk video/foto besar atau banyak foto. Field foto kosong pada dokumen lama tetap valid; URL lama masih dapat ditampilkan jika tersedia. Tidak ada migrasi atau penghapusan data otomatis.

## Tes demo
- Login akun uji; pilih mode Panti Asuhan di halaman Akun.
- Buka Info Panti Asuhan. Jika belum ada profil, daftarkan dengan nama dan alamat fiktif untuk pengujian. Koordinat dapat diisi melalui GPS atau manual. Admin yang mengubah verified ke true via Console jika memang perlu untuk demo.
- Tekan Buat data DEMO secara sadar hanya pada akun test. Buka tab postingan dan kebutuhan. Cek orphanages, posts, needs di Firebase Console.
- Tambah kebutuhan baru (judul, periode, deskripsi, satuan, target, harga dan deadline). Cek progres awal nol.
- Tambah postingan, pilih foto barang/kegiatan tanpa orang/data pribadi; cek field photoBase64 pada posts. Untuk kebutuhan/laporan field-nya sama, bukti pencairan receiptBase64.
- Login donatur lain dan buka Panti Asuhan Sekitar. Izinkan GPS. Buka profil dan kebutuhan; tombol untuk upload tidak boleh tersedia bagi akun lain.
- Buka kampanye nyata di database yang dibuat Matthew. Buka Informasi Penggunaan Dana, Riwayat Pencairan, Laporan Kegiatan.
- Gunakan akun pengelola kampanye (organizerId UID atau ID orphanage milik akun itu) untuk catat pencairan aktual/test, dengan tanda terima fiktif yang sudah disamarkan. Tidak boleh melebihi dana tercatat. Tambah laporan.
- Jika Firestore menolak query, minta Vincent memeriksa rules, bukan mengatur allow read, write: if true.
- Tes pembayaran need setelah integrasi Matthew (lihat kontrak di bawah).

## Kontrak integrasi antaranggota

### Matthew - checkout kebutuhan (belum dapat diaktifkan dengan main snapshot)
Tombol pada detail kebutuhan memiliki target Firestore asli. Sebelum mengaktifkannya, Matthew perlu:
- Menangani arguments NeedCheckoutTarget (extends DonationCampaign pada snapshot main). Field targetType = 'need', targetId, pricePerUnit dan id = ID kebutuhan.
- Simpan donations dengan targetType = 'need', targetId tersebut, amount, userId, status, dan field kontrak lain.
- Saat paid, update needs/{targetId}.collectedQty dengan mekanisme transaction yang idempotent sesuai aturan pembulatan nominal/jumlah satuan yang disepakati. Jangan update campaigns untuk kebutuhan.
- Pastikan saldo/status/progress tidak berubah dua kali saat retry. Jangan menganggap nominal QRIS simulasi sebagai pembayaran nyata.
- Setelah terintegrasi dan dites, baru jalankan flutter run --dart-define=NEED_CHECKOUT_READY=true.
- Jika Matthew telah memindahkan DonationCampaign / route, adaptasi import dan argument ke tipe final miliknya.
- Field organizerId pada campaigns untuk akses catat pencairan harus UID pengelola atau orphanage ID, sesuai kontrak.
- Riwayat donatur / doa sekarang memakai data donations paid, tetapi rules produksi harus mengarah ke projection publik, bukan membuka dokumen pribadi.

### Bryan
- Pakai OrphanageService().watchOrphanages() dan .watchNeeds() untuk beranda.
- Hasil watchNeeds adalah List<NeedRecord>, kompatibel dengan tipe lama OrphanageNeed. Gunakan LiveNeedCard agar verified sesuai database.
- Route /orphanage-profile menerima orphanageId (String).
- Route /orphanage-need menerima String ID atau OrphanageNeed kompatibel.
- Untuk chat dari profil, Bryan dapat memakai Orphanage.ownerUid untuk mencari/membuat chat direct. Tombol dummy chat tidak dipertahankan agar tidak menghubungi orang yang salah.

### Vincent
- Review docs/gilbert/firestore_rules_proposal.txt. Proposal Storage lama hanya untuk jika tim kembali ke Storage dengan Blaze. Untuk Firestore, pertimbangkan exemption single-field index pada photoBase64 (posts, needs, activity_reports) dan receiptBase64 (disbursements); jangan query string foto.
- Wildcard development rules pada main memberi akses luas; aturan spesifik saja tidak mengatasi itu jika wildcard tetap aktif.
- Jangan deploy proposal ini tanpa menyatukan rules setiap fitur; terutama kebutuhan pembayaran dan akses donasi.
- Profile panti terkait users/{uid}.orphanageId melalui transaction. Jangan mengizinkan pengelola mengubah verified sendiri.
- Disbursement hanya record demo; validasi jumlah pada client tidak atomik terhadap penulisan paralel. Untuk penggunaan sungguhan harus dibuat transaksi backend tepercaya, audit, dan rules ketat.

## Batasan
- Revisi foto Spark dibuat di atas installer Gilbert v1. Unit test kompresi dan build Android perlu dijalankan pada laptop.
- Berdasarkan ZIP main commit 0effb436; tidak menggunakan source terbaru branch anggota lain karena akses GitHub dari lingkungan pengerjaan gagal.
- Belum diuji dengan Flutter SDK, emulator, atau Firebase kelompok di lingkungan ini. Installer menjalankan dependency resolution, model tests dan analyzer lokal; jika error kirim log.
- Bonus AI blur tidak diimplementasikan. Jangan unggah foto wajah anak yang tidak disamarkan. Peta geografis interaktif bukan syarat PDF; daftar jarak GPS tersedia.
- Tidak ada auto-commit/push/merge atau perubahan langsung konfigurasi Firebase/rules produksi.
- File UI shared donation_transparency_screens.dart dan app_routes.dart dapat membutuhkan review/merge bersama tim.

## Revisi transparansi dan mode DEMO
- Menu Akun > Akuntabilitas & Transparansi sekarang menampilkan daftar dokumen asli `campaigns`, tidak lagi memilih `camp-1` dummy.
- Saat Matthew belum memasukkan kampanye, akun mode Panti Asuhan dapat memilih **Buka transparansi DEMO**.
- Konfirmasi akan membuat satu dokumen `gilbert_transparency_demos/{uid}` (jika belum ada). Angka Rp500.000 terkumpul, 10 donatur, dan Rp1.000.000 target hanya data fiktif. Tidak ada donasi atau transfer nyata.
- Riwayat pencairan dan laporan pada mode ini masuk ke subkoleksi `disbursements` dan `activity_reports` di bawah dokumen tersebut, tidak ke koleksi milik Matthew. Data demo persisten sampai dihapus oleh administrator; jangan gunakan data pribadi.
- Tes: pencairan Rp100.000 dengan foto fiktif, kembali ke ringkasan, sisa Rp400.000. Tambah laporan dengan gambar aman; pastikan kedua data tetap terlihat setelah membuka ulang.
- Logika baca/tulis fitur transparansi memakai service yang sama, dengan lokasi data berbeda. Pengujian DEMO tidak membuktikan integrasi campaigns/donations Matthew. Ulangi pada kampanye asli dan rules final setelah integrasi.
- Draft rules di docs/gilbert/firestore_rules_proposal.txt, jangan deploy tanpa review Vincent. Wildcard development harus diganti, karena data demo dapat diakses klien lain selama wildcard lama aktif. Tidak ada perubahan billing, penghapusan data, atau deploy otomatis.
