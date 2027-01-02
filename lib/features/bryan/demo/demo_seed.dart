import '../reminders/reminder_models.dart';
import 'demo_models.dart';

/// Seed awal Interactive Demo Mode milik Bryan (12 user, 10 chat, 5 komunitas,
/// 6 campaign preview, 10 notifikasi). Hanya digunakan lokal, tidak masuk Firestore.
class DemoSeed {
  DemoSeed._();

  static const _aAditya = 'assets/demo/avatars/aditya.jpg';
  static const _aNadia = 'assets/demo/avatars/nadia.jpg';
  static const _aRizky = 'assets/demo/avatars/rizky.jpg';
  static const _oKasih = 'assets/demo/orphanages/kasih_bunda.jpg';
  static const _cRelawan = 'assets/demo/communities/relawan_surabaya.jpg';
  static const _cEdu = 'assets/demo/communities/sahabat_pendidikan.jpg';
  static const _cBerbagi = 'assets/demo/communities/berbagi_kebaikan.jpg';
  static const _dSekolah = 'assets/demo/donations/perlengkapan_sekolah.jpg';
  static const _dSembako = 'assets/demo/donations/paket_sembako.jpg';
  static const _dRenovasi = 'assets/demo/donations/renovasi_ruang_belajar.jpg';

  static List<DemoUser> users([DateTime? ref]) {
    final now = ref ?? DateTime.now();
    return [
      DemoUser(
        id: 'demo_user_01',
        displayName: 'Aditya Pratama',
        username: 'adityapratama',
        avatarAsset: _aAditya,
        bio: 'Relawan pendidikan anak',
        isOnline: true,
        lastActiveAt: now.subtract(const Duration(minutes: 2)),
        mutualFriendsCount: 5,
      ),
      DemoUser(
        id: 'demo_user_02',
        displayName: 'Nadia Putri',
        username: 'nadiaputri',
        avatarAsset: _aNadia,
        bio: 'Suka berbagi dan kegiatan sosial',
        isOnline: false,
        lastActiveAt: now.subtract(const Duration(minutes: 34)),
        mutualFriendsCount: 6,
      ),
      DemoUser(
        id: 'demo_user_03',
        displayName: 'Rizky Saputra',
        username: 'rizkysaputra',
        avatarAsset: _aRizky,
        bio: 'Volunteer komunitas Surabaya',
        isOnline: true,
        lastActiveAt: now.subtract(const Duration(minutes: 1)),
        mutualFriendsCount: 4,
      ),
      DemoUser(
        id: 'demo_user_04',
        displayName: 'Salsabila Zahra',
        username: 'salsabilaz',
        bio: 'Peduli pendidikan dan literasi',
        isOnline: true,
        lastActiveAt: now.subtract(const Duration(minutes: 8)),
        mutualFriendsCount: 3,
      ),
      DemoUser(
        id: 'demo_user_05',
        displayName: 'Kevin Wijaya',
        username: 'kevinwijaya',
        bio: 'Aktif dalam kegiatan donasi',
        isOnline: false,
        lastActiveAt: now.subtract(const Duration(hours: 2)),
        mutualFriendsCount: 4,
      ),
      DemoUser(
        id: 'demo_user_06',
        displayName: 'Citra Maharani',
        username: 'citramhr',
        bio: 'Komunitas dan kegiatan sosial',
        isOnline: false,
        lastActiveAt: now.subtract(const Duration(hours: 1)),
        mutualFriendsCount: 5,
      ),
      DemoUser(
        id: 'demo_user_07',
        displayName: 'Dimas Nugroho',
        username: 'dimasnug',
        bio: 'Relawan bantuan pangan',
        isOnline: false,
        lastActiveAt: now.subtract(const Duration(hours: 5)),
        mutualFriendsCount: 2,
      ),
      DemoUser(
        id: 'demo_user_08',
        displayName: 'Olivia Tan',
        username: 'oliviatan',
        bio: 'Senang membantu sesama',
        isOnline: true,
        lastActiveAt: now.subtract(const Duration(minutes: 12)),
        mutualFriendsCount: 3,
      ),
      DemoUser(
        id: 'demo_user_09',
        displayName: 'Fajar Ramadhan',
        username: 'fajarrmd',
        bio: 'Koordinator kegiatan sosial',
        isOnline: false,
        lastActiveAt: now.subtract(const Duration(hours: 3)),
        mutualFriendsCount: 4,
      ),
      DemoUser(
        id: 'demo_user_10',
        displayName: 'Michelle Aurelia',
        username: 'michellea',
        bio: 'Volunteer penggalangan dana',
        isOnline: true,
        lastActiveAt: now.subtract(const Duration(minutes: 19)),
        mutualFriendsCount: 2,
      ),
      DemoUser(
        id: 'demo_user_11',
        displayName: 'Bima Santoso',
        username: 'bimasantoso',
        bio: 'Relawan lingkungan',
        isOnline: false,
        lastActiveAt: now.subtract(const Duration(hours: 7)),
        mutualFriendsCount: 1,
      ),
      DemoUser(
        id: 'demo_user_12',
        displayName: 'Jessica Hartono',
        username: 'jessicah',
        bio: 'Pemerhati pendidikan anak',
        isOnline: false,
        lastActiveAt: now.subtract(const Duration(days: 1)),
        mutualFriendsCount: 3,
      ),
      // Organisasi / Panti
      DemoUser(
        id: 'demo_org_01',
        displayName: 'Panti Asuhan Kasih Bunda',
        username: 'kasihbunda',
        avatarAsset: _oKasih,
        bio: 'Panti asuhan terverifikasi di Surabaya',
        isOnline: true,
        lastActiveAt: now.subtract(const Duration(minutes: 5)),
        isOrganization: true,
      ),
      DemoUser(
        id: 'demo_org_02',
        displayName: 'Yayasan Harapan Anak',
        username: 'harapananak',
        avatarAsset: _cBerbagi,
        bio: 'Yayasan peduli pangan & pendidikan anak',
        isOnline: false,
        lastActiveAt: now.subtract(const Duration(hours: 4)),
        isOrganization: true,
      ),
    ];
  }

  static List<DemoFriendship> friendships([DateTime? ref]) {
    final now = ref ?? DateTime.now();
    return [
      // 4 Existing Friends
      DemoFriendship(
        userId: 'demo_user_01',
        relation: DemoFriendRelation.friend,
        updatedAt: now.subtract(const Duration(days: 14)),
      ),
      DemoFriendship(
        userId: 'demo_user_02',
        relation: DemoFriendRelation.friend,
        updatedAt: now.subtract(const Duration(days: 12)),
      ),
      DemoFriendship(
        userId: 'demo_user_03',
        relation: DemoFriendRelation.friend,
        updatedAt: now.subtract(const Duration(days: 9)),
      ),
      DemoFriendship(
        userId: 'demo_user_06',
        relation: DemoFriendRelation.friend,
        updatedAt: now.subtract(const Duration(days: 6)),
      ),
      // 4 Incoming Requests
      DemoFriendship(
        userId: 'demo_user_04',
        relation: DemoFriendRelation.incomingRequest,
        updatedAt: now.subtract(const Duration(minutes: 20)),
      ),
      DemoFriendship(
        userId: 'demo_user_05',
        relation: DemoFriendRelation.incomingRequest,
        updatedAt: now.subtract(const Duration(hours: 2)),
      ),
      DemoFriendship(
        userId: 'demo_user_08',
        relation: DemoFriendRelation.incomingRequest,
        updatedAt: now.subtract(const Duration(hours: 5)),
      ),
      DemoFriendship(
        userId: 'demo_user_10',
        relation: DemoFriendRelation.incomingRequest,
        updatedAt: now.subtract(const Duration(days: 1)),
      ),
      // 4 Outgoing Requests
      DemoFriendship(
        userId: 'demo_user_07',
        relation: DemoFriendRelation.outgoingRequest,
        updatedAt: now.subtract(const Duration(hours: 1)),
      ),
      DemoFriendship(
        userId: 'demo_user_09',
        relation: DemoFriendRelation.outgoingRequest,
        updatedAt: now.subtract(const Duration(hours: 6)),
      ),
      DemoFriendship(
        userId: 'demo_user_12',
        relation: DemoFriendRelation.outgoingRequest,
        updatedAt: now.subtract(const Duration(days: 1, hours: 3)),
      ),
      DemoFriendship(
        userId: 'demo_user_11',
        relation: DemoFriendRelation.outgoingRequest,
        updatedAt: now.subtract(const Duration(days: 2)),
      ),
    ];
  }

  static List<DemoCampaign> campaigns() => const [
    DemoCampaign(
      id: 'demo_camp_01',
      title: 'Bantuan Perlengkapan Sekolah',
      organizer: 'Sahabat Pendidikan Anak',
      imageAsset: _dSekolah,
      collected: 8500000,
      target: 12000000,
      description: 'Tas, buku tulis, pensil, dan sepatu baru untuk siswa panti.',
    ),
    DemoCampaign(
      id: 'demo_camp_02',
      title: 'Paket Sembako untuk Panti',
      organizer: 'Panti Asuhan Kasih Bunda',
      imageAsset: _dSembako,
      collected: 4200000,
      target: 6000000,
      description: 'Beras, minyak goreng, susu, dan bahan pangan bergizi.',
    ),
    DemoCampaign(
      id: 'demo_camp_03',
      title: 'Renovasi Ruang Belajar',
      organizer: 'Cahaya Pendidikan',
      imageAsset: _dRenovasi,
      collected: 36500000,
      target: 50000000,
      description: 'Pengecatan ulang dan perbaikan meja kursi ruang belajar.',
    ),
    DemoCampaign(
      id: 'demo_camp_04',
      title: 'Bantuan Buku Bacaan Anak',
      organizer: 'Gerakan Berbagi Kebaikan',
      imageAsset: _cEdu,
      collected: 3100000,
      target: 5000000,
      description: 'Pengadaan 200 buku cerita & literasi untuk pojok baca panti.',
    ),
    DemoCampaign(
      id: 'demo_camp_05',
      title: 'Kebutuhan Peralatan Kesehatan',
      organizer: 'Yayasan Harapan Anak',
      imageAsset: _cBerbagi,
      collected: 6400000,
      target: 10000000,
      description: 'Vitamin, kotak P3K, dan perlengkapan kebersihan anak asuh.',
    ),
    DemoCampaign(
      id: 'demo_camp_06',
      title: 'Program Makan Bergizi Anak',
      organizer: 'Komunitas Relawan Surabaya',
      imageAsset: _dSembako,
      collected: 9800000,
      target: 15000000,
      description: 'Dukungan makan siang sehat rutin setiap akhir pekan.',
    ),
  ];

  static List<DemoCommGroup> communities([DateTime? ref]) {
    final now = ref ?? DateTime.now();
    return [
      // 1. Joined as Member (8 members)
      DemoCommGroup(
        id: 'demo_community_01',
        name: 'Komunitas Relawan Surabaya',
        category: 'Volunteer',
        isPrivate: false,
        description:
            'Komunitas relawan yang aktif mengadakan kegiatan sosial, kunjungan panti, dan penggalangan bantuan di Surabaya.',
        rules: '1. Saling menghormati antar anggota.\n2. Dilarang spam atau promosi di luar kegiatan sosial.\n3. Jaga privasi data penerima bantuan.',
        avatarAsset: _cRelawan,
        coverAsset: _dSembako,
        conversationId: 'demo_conv_08',
        sharedCampaignIds: ['demo_camp_02', 'demo_camp_06'],
        announcements: [
          DemoCommAnnouncement(
            id: 'ann_01',
            authorName: 'Aditya Pratama',
            title: 'Kegiatan Sosial Hari Minggu',
            body: 'Kumpul di depan Panti Asuhan Kasih Bunda pukul 08.45 WIB. Bawa topi dan air minum.',
            createdAt: now.subtract(const Duration(hours: 6)),
          ),
        ],
        members: [
          DemoCommMember(userId: 'demo_user_01', role: DemoCommRole.owner, joinedAt: now.subtract(const Duration(days: 120))),
          DemoCommMember(userId: 'demo_user_02', role: DemoCommRole.admin, joinedAt: now.subtract(const Duration(days: 100))),
          DemoCommMember(userId: 'demo_user_03', role: DemoCommRole.moderator, joinedAt: now.subtract(const Duration(days: 90))),
          DemoCommMember(userId: 'demo_user_06', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 60))),
          DemoCommMember(userId: 'demo_user_05', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 45))),
          DemoCommMember(userId: 'demo_user_08', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 30))),
          DemoCommMember(userId: 'demo_user_09', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 20))),
          DemoCommMember(userId: 'me', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 10))),
        ],
      ),
      // 2. Joined as Member (6 members)
      DemoCommGroup(
        id: 'demo_community_02',
        name: 'Sahabat Pendidikan Anak',
        category: 'Education',
        isPrivate: false,
        description:
            'Komunitas yang berfokus pada donasi buku, perlengkapan sekolah, dan kegiatan belajar bersama anak-anak.',
        rules: '1. Prioritaskan konten edukasi dan literasi.\n2. Laporkan kegiatan belajar secara jujur.',
        avatarAsset: _cEdu,
        coverAsset: _dSekolah,
        conversationId: 'demo_conv_09',
        sharedCampaignIds: ['demo_camp_01', 'demo_camp_04'],
        announcements: [
          DemoCommAnnouncement(
            id: 'ann_02',
            authorName: 'Nadia Putri',
            title: 'Buku Donasi Sudah Terkumpul',
            body: 'Terima kasih! 120 buku cerita telah terkumpul untuk pengiriman akhir pekan ini.',
            createdAt: now.subtract(const Duration(days: 1)),
          ),
        ],
        members: [
          DemoCommMember(userId: 'demo_user_04', role: DemoCommRole.owner, joinedAt: now.subtract(const Duration(days: 95))),
          DemoCommMember(userId: 'demo_user_02', role: DemoCommRole.admin, joinedAt: now.subtract(const Duration(days: 80))),
          DemoCommMember(userId: 'demo_user_12', role: DemoCommRole.moderator, joinedAt: now.subtract(const Duration(days: 70))),
          DemoCommMember(userId: 'demo_user_01', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 40))),
          DemoCommMember(userId: 'demo_user_10', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 25))),
          DemoCommMember(userId: 'me', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 8))),
        ],
      ),
      // 3. Joined as OWNER (5 members + 3 incoming join requests!)
      DemoCommGroup(
        id: 'demo_community_03',
        name: 'Gerakan Berbagi Kebaikan',
        category: 'Social Donation',
        isPrivate: true,
        description:
            'Tempat berkumpulnya relawan yang ingin membantu pemenuhan kebutuhan keluarga dan anak-anak yang membutuhkan.',
        rules: '1. Komunitas privat, hanya anggota terverifikasi.\n2. Semua rencana penyaluran wajib diumumkan di tab Pengumuman.',
        avatarAsset: _cBerbagi,
        coverAsset: _dRenovasi,
        conversationId: 'demo_conv_10',
        sharedCampaignIds: ['demo_camp_03', 'demo_camp_05'],
        joinRequestUserIds: ['demo_user_12', 'demo_user_11', 'demo_user_04'],
        announcements: [
          DemoCommAnnouncement(
            id: 'ann_03',
            authorName: 'Saya (Owner)',
            title: 'Selamat Datang Anggota Baru',
            body: 'Silakan perkenalkan diri di tab Diskusi dan pilih kegiatan yang ingin kamu bantu!',
            createdAt: now.subtract(const Duration(days: 2)),
          ),
        ],
        members: [
          DemoCommMember(userId: 'me', role: DemoCommRole.owner, joinedAt: now.subtract(const Duration(days: 60))),
          DemoCommMember(userId: 'demo_user_05', role: DemoCommRole.admin, joinedAt: now.subtract(const Duration(days: 50))),
          DemoCommMember(userId: 'demo_user_06', role: DemoCommRole.moderator, joinedAt: now.subtract(const Duration(days: 40))),
          DemoCommMember(userId: 'demo_user_07', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 20))),
          DemoCommMember(userId: 'demo_user_08', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 12))),
        ],
      ),
      // 4. Not Joined (Public, 4 members)
      DemoCommGroup(
        id: 'demo_community_04',
        name: 'Peduli Panti Indonesia',
        category: 'Orphanage Support',
        isPrivate: false,
        description:
            'Komunitas yang mendukung kegiatan dan kebutuhan panti asuhan melalui bantuan, relawan, dan informasi sosial.',
        rules: '1. Hormati aturan setiap panti asuhan.\n2. Dilarang mengunggah wajah anak tanpa izin.',
        avatarAsset: _oKasih,
        coverAsset: _oKasih,
        conversationId: 'demo_conv_comm_04',
        sharedCampaignIds: ['demo_camp_02'],
        members: [
          DemoCommMember(userId: 'demo_user_09', role: DemoCommRole.owner, joinedAt: now.subtract(const Duration(days: 80))),
          DemoCommMember(userId: 'demo_user_10', role: DemoCommRole.admin, joinedAt: now.subtract(const Duration(days: 60))),
          DemoCommMember(userId: 'demo_user_11', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 30))),
          DemoCommMember(userId: 'demo_user_12', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 15))),
        ],
      ),
      // 5. Not Joined (Private, 3 members)
      DemoCommGroup(
        id: 'demo_community_05',
        name: 'Relawan Hijau Bersama',
        category: 'Environment',
        isPrivate: true,
        description:
            'Komunitas yang mengadakan aksi lingkungan sekaligus program sosial bagi masyarakat sekitar.',
        rules: '1. Wajib konfirmasi kehadiran minimal H-1.\n2. Gunakan botol minum isi ulang.',
        avatarAsset: _cRelawan,
        coverAsset: _dRenovasi,
        conversationId: 'demo_conv_comm_05',
        members: [
          DemoCommMember(userId: 'demo_user_11', role: DemoCommRole.owner, joinedAt: now.subtract(const Duration(days: 50))),
          DemoCommMember(userId: 'demo_user_03', role: DemoCommRole.admin, joinedAt: now.subtract(const Duration(days: 35))),
          DemoCommMember(userId: 'demo_user_07', role: DemoCommRole.member, joinedAt: now.subtract(const Duration(days: 10))),
        ],
      ),
    ];
  }

  static List<DemoChatConversation> conversations([DateTime? ref]) {
    final now = ref ?? DateTime.now();
    DemoChatMessage m(
      String id,
      String senderId,
      String senderName,
      String? avatar,
      String text,
      Duration ago, {
      String type = 'text',
      String? image,
      String? replyTo,
      String? shareCamp,
      Map<String, List<String>>? reactions,
      bool read = true,
    }) => DemoChatMessage(
      id: id,
      senderId: senderId,
      senderName: senderName,
      senderAvatar: avatar,
      text: text,
      createdAt: now.subtract(ago),
      messageType: type,
      imageAsset: image,
      replyToText: replyTo,
      shareCampaignId: shareCamp,
      reactions: reactions,
      isRead: read,
    );

    return [
      // 1. Aditya Pratama (Personal, Unread 2, Online, Pinned)
      DemoChatConversation(
        id: 'demo_conv_01',
        type: 'personal',
        title: 'Aditya Pratama',
        peerId: 'demo_user_01',
        avatarAsset: _aAditya,
        isOnline: true,
        isPinned: true,
        unreadCount: 2,
        messages: [
          m('c1_1', 'demo_user_01', 'Aditya Pratama', _aAditya, 'Halo! Apa kabar?', const Duration(hours: 3)),
          m('c1_2', 'me', 'Saya', null, 'Baik banget Dit! Gimana persiapan kunjungan?', const Duration(hours: 2, minutes: 50)),
          m('c1_3', 'demo_user_01', 'Aditya Pratama', _aAditya, 'Lancar, paket buku sudah dipacking semua.', const Duration(hours: 2, minutes: 40)),
          m('c1_4', 'demo_user_01', 'Aditya Pratama', _aAditya, 'Foto perlengkapan sekolah', const Duration(hours: 2, minutes: 35), type: 'image', image: _dSekolah),
          m('c1_5', 'me', 'Saya', null, 'Keren banget! Semoga anak-anak senang ya.', const Duration(hours: 2, minutes: 20), reactions: {'❤️': ['demo_user_01']}),
          m('c1_6', 'demo_user_01', 'Aditya Pratama', _aAditya, 'Aamiin! Nadia dan Rizky juga ikut besok.', const Duration(minutes: 15), read: false),
          m('c1_7', 'demo_user_01', 'Aditya Pratama', _aAditya, 'Besok kita ketemu di panti jam 09.00 ya!', const Duration(minutes: 10), read: false),
        ],
      ),
      // 2. Nadia Putri (Personal, Unread 0, Offline)
      DemoChatConversation(
        id: 'demo_conv_02',
        type: 'personal',
        title: 'Nadia Putri',
        peerId: 'demo_user_02',
        avatarAsset: _aNadia,
        isOnline: false,
        unreadCount: 0,
        messages: [
          m('c2_1', 'me', 'Saya', null, 'Hai Nad, aku nemu campaign bagus nih!', const Duration(hours: 5)),
          m('c2_2', 'me', 'Saya', null, 'Bantuan Perlengkapan Sekolah', const Duration(hours: 4, minutes: 58), type: 'donation_share', shareCamp: 'demo_camp_01'),
          m('c2_3', 'demo_user_02', 'Nadia Putri', _aNadia, 'Wah makasih infonya!', const Duration(hours: 4, minutes: 40)),
          m('c2_4', 'demo_user_02', 'Nadia Putri', _aNadia, 'Anak-anak pasti butuh banget tas dan buku baru.', const Duration(hours: 4, minutes: 35)),
          m('c2_5', 'me', 'Saya', null, 'Betul, targetnya juga sudah hampir tercapai.', const Duration(hours: 4, minutes: 20)),
          m('c2_6', 'demo_user_02', 'Nadia Putri', _aNadia, 'Aku sudah lihat campaign yang kamu bagikan, menarik banget!', const Duration(hours: 4, minutes: 5)),
        ],
      ),
      // 3. Rizky Saputra (Personal, Unread 3, Online)
      DemoChatConversation(
        id: 'demo_conv_03',
        type: 'personal',
        title: 'Rizky Saputra',
        peerId: 'demo_user_03',
        avatarAsset: _aRizky,
        isOnline: true,
        unreadCount: 3,
        messages: [
          m('c3_1', 'me', 'Saya', null, 'Riz, dokumentasi minggu lalu sudah beres?', const Duration(hours: 6)),
          m('c3_2', 'demo_user_03', 'Rizky Saputra', _aRizky, 'Sudah dong, lagi disortir dikit biar rapi.', const Duration(hours: 5, minutes: 45)),
          m('c3_3', 'me', 'Saya', null, 'Siap, ditunggu buat laporan kegiatan ya.', const Duration(hours: 5, minutes: 30)),
          m('c3_4', 'demo_user_03', 'Rizky Saputra', _aRizky, 'Beres! Hasil fotonya bagus-bagus.', const Duration(minutes: 40), read: false),
          m('c3_5', 'demo_user_03', 'Rizky Saputra', _aRizky, 'Aku kasih watermark Bantu Kita sekalian ya.', const Duration(minutes: 36), read: false),
          m('c3_6', 'demo_user_03', 'Rizky Saputra', _aRizky, 'Nanti aku kirim foto kegiatan kemarin ya.', const Duration(minutes: 30), read: false),
        ],
      ),
      // 4. Citra Maharani (Personal, Unread 1)
      DemoChatConversation(
        id: 'demo_conv_04',
        type: 'personal',
        title: 'Citra Maharani',
        peerId: 'demo_user_06',
        unreadCount: 1,
        messages: [
          m('c4_1', 'demo_user_06', 'Citra Maharani', null, 'Hai! Makasih udah bantu angkut paket sembako kemarin.', const Duration(days: 1, hours: 3)),
          m('c4_2', 'me', 'Saya', null, 'Sama-sama Citra, senang bisa ikut bantu!', const Duration(days: 1, hours: 2, minutes: 40)),
          m('c4_3', 'demo_user_06', 'Citra Maharani', null, 'Anak-anak juga semangat banget waktu sesi belajar.', const Duration(days: 1, hours: 2)),
          m('c4_4', 'me', 'Saya', null, 'Kapan-kapan kita adain lagi ya.', const Duration(days: 1, hours: 1, minutes: 40)),
          m('c4_5', 'demo_user_06', 'Citra Maharani', null, 'Setuju! Nanti aku kabari jadwal berikutnya.', const Duration(hours: 7)),
          m('c4_6', 'demo_user_06', 'Citra Maharani', null, 'Terima kasih sudah ikut kegiatan minggu lalu!', const Duration(hours: 6, minutes: 45), read: false),
        ],
      ),
      // 5. Salsabila Zahra (Personal — non-friend / incoming request, Unread 1)
      DemoChatConversation(
        id: 'demo_conv_05',
        type: 'personal',
        title: 'Salsabila Zahra',
        peerId: 'demo_user_04',
        unreadCount: 1,
        messages: [
          m('c5_1', 'demo_user_04', 'Salsabila Zahra', null, 'Permisi kak, aku dapat rekomendasi kontak kakak dari Nadia.', const Duration(hours: 8)),
          m('c5_2', 'me', 'Saya', null, 'Halo Salsabila! Ada yang bisa dibantu?', const Duration(hours: 7, minutes: 45)),
          m('c5_3', 'demo_user_04', 'Salsabila Zahra', null, 'Aku lagi cari info kegiatan relawan di Surabaya.', const Duration(hours: 7, minutes: 30)),
          m('c5_4', 'demo_user_04', 'Salsabila Zahra', null, 'Sekalian sudah aku kirim permintaan pertemanan ya.', const Duration(hours: 7, minutes: 20)),
          m('c5_5', 'me', 'Saya', null, 'Oke siap, nanti aku cek ya!', const Duration(hours: 7, minutes: 10)),
          m('c5_6', 'demo_user_04', 'Salsabila Zahra', null, 'Halo, boleh tanya tentang komunitas relawan?', const Duration(hours: 3), read: false),
        ],
      ),
      // 6. Panti Asuhan Kasih Bunda (Organization, Unread 1)
      DemoChatConversation(
        id: 'demo_conv_06',
        type: 'organization',
        title: 'Panti Asuhan Kasih Bunda',
        peerId: 'demo_org_01',
        avatarAsset: _oKasih,
        isOnline: true,
        unreadCount: 1,
        messages: [
          m('c6_1', 'demo_org_01', 'Panti Asuhan Kasih Bunda', _oKasih, 'Selamat siang! Terima kasih sudah menghubungi Panti Asuhan Kasih Bunda.', const Duration(hours: 9)),
          m('c6_2', 'me', 'Saya', null, 'Apakah saat ini ada kebutuhan mendesak yang bisa dibantu?', const Duration(hours: 8, minutes: 50)),
          m('c6_3', 'demo_org_01', 'Panti Asuhan Kasih Bunda', _oKasih, 'Saat ini kami membutuhkan paket sembako dan perlengkapan sekolah.', const Duration(hours: 8, minutes: 40)),
          m('c6_4', 'demo_org_01', 'Panti Asuhan Kasih Bunda', _oKasih, 'Paket Sembako untuk Panti', const Duration(hours: 8, minutes: 35), type: 'donation_share', shareCamp: 'demo_camp_02'),
          m('c6_5', 'me', 'Saya', null, 'Baik Bu, nanti kami bantu bagikan ke komunitas juga ya!', const Duration(hours: 8, minutes: 15)),
          m('c6_6', 'demo_org_01', 'Panti Asuhan Kasih Bunda', _oKasih, 'Terima kasih, bantuan perlengkapan sekolah sangat berarti bagi kami.', const Duration(hours: 1, minutes: 20), read: false),
        ],
      ),
      // 7. Yayasan Harapan Anak (Organization, Unread 0)
      DemoChatConversation(
        id: 'demo_conv_07',
        type: 'organization',
        title: 'Yayasan Harapan Anak',
        peerId: 'demo_org_02',
        avatarAsset: _cBerbagi,
        unreadCount: 0,
        messages: [
          m('c7_1', 'me', 'Saya', null, 'Selamat pagi Yayasan Harapan Anak, izin tanya jadwal kegiatan.', const Duration(days: 1, hours: 5)),
          m('c7_2', 'demo_org_02', 'Yayasan Harapan Anak', _cBerbagi, 'Pagi kak! Untuk pembagian sembako dijadwalkan akhir pekan ini.', const Duration(days: 1, hours: 4, minutes: 30)),
          m('c7_3', 'demo_org_02', 'Yayasan Harapan Anak', _cBerbagi, 'Kebutuhan Peralatan Kesehatan', const Duration(days: 1, hours: 4), type: 'donation_share', shareCamp: 'demo_camp_05'),
          m('c7_4', 'me', 'Saya', null, 'Noted, terima kasih banyak infonya!', const Duration(days: 1, hours: 3, minutes: 30)),
          m('c7_5', 'demo_org_02', 'Yayasan Harapan Anak', _cBerbagi, 'Sama-sama kak, pintu kami selalu terbuka.', const Duration(days: 1, hours: 3)),
          m('c7_6', 'demo_org_02', 'Yayasan Harapan Anak', _cBerbagi, 'Kegiatan pembagian sembako akan dilaksanakan hari Minggu.', const Duration(days: 1, hours: 2)),
        ],
      ),
      // 8. Komunitas Relawan Surabaya (Community, Unread 4, 8+ msgs)
      DemoChatConversation(
        id: 'demo_conv_08',
        type: 'community',
        title: 'Komunitas Relawan Surabaya',
        communityId: 'demo_community_01',
        avatarAsset: _cRelawan,
        unreadCount: 4,
        messages: [
          m('c8_1', 'demo_user_01', 'Aditya Pratama', _aAditya, 'Halo semuanya! Minggu ini kita akan mengunjungi panti asuhan.', const Duration(hours: 10), type: 'announcement'),
          m('c8_2', 'demo_user_02', 'Nadia Putri', _aNadia, 'Kegiatan dimulai pukul 09.00 pagi ya!', const Duration(hours: 9, minutes: 45)),
          m('c8_3', 'demo_user_03', 'Rizky Saputra', _aRizky, 'Untuk yang ingin ikut, silakan konfirmasi di grup.', const Duration(hours: 9, minutes: 30)),
          m('c8_4', 'me', 'Saya', null, 'Aku ikut! Perlu membawa sesuatu?', const Duration(hours: 9, minutes: 10)),
          m('c8_5', 'demo_user_02', 'Nadia Putri', _aNadia, 'Boleh membawa buku bacaan atau alat tulis.', const Duration(hours: 8, minutes: 55), replyTo: 'Aku ikut! Perlu membawa sesuatu?'),
          m('c8_6', 'demo_user_06', 'Citra Maharani', null, 'Aku bisa bantu menyiapkan paket sembako.', const Duration(hours: 8, minutes: 30), read: false),
          m('c8_7', 'demo_user_05', 'Kevin Wijaya', null, 'Aku juga ingin bergabung.', const Duration(hours: 8, minutes: 10), read: false),
          m('c8_8', 'demo_user_01', 'Aditya Pratama', _aAditya, 'Paket sembako yang sudah terkumpul', const Duration(hours: 7, minutes: 50), type: 'image', image: _dSembako, read: false),
          m('c8_9', 'demo_user_01', 'Aditya Pratama', _aAditya, 'Jangan lupa kegiatan sosial hari Minggu!', const Duration(minutes: 45), read: false),
        ],
      ),
      // 9. Sahabat Pendidikan Anak (Community, Unread 2, 8 msgs)
      DemoChatConversation(
        id: 'demo_conv_09',
        type: 'community',
        title: 'Sahabat Pendidikan Anak',
        communityId: 'demo_community_02',
        avatarAsset: _cEdu,
        unreadCount: 2,
        messages: [
          m('c9_1', 'demo_user_04', 'Salsabila Zahra', null, 'Teman-teman, yuk bantu kampanye buku bacaan bulan ini!', const Duration(days: 1, hours: 8)),
          m('c9_2', 'demo_user_04', 'Salsabila Zahra', null, 'Bantuan Buku Bacaan Anak', const Duration(days: 1, hours: 7, minutes: 58), type: 'donation_share', shareCamp: 'demo_camp_04'),
          m('c9_3', 'demo_user_12', 'Jessica Hartono', null, 'Aku sudah siapkan 15 buku cerita layak baca.', const Duration(days: 1, hours: 7)),
          m('c9_4', 'demo_user_01', 'Aditya Pratama', _aAditya, 'Mantap banget! Nanti aku jemput ya.', const Duration(days: 1, hours: 6, minutes: 40)),
          m('c9_5', 'me', 'Saya', null, 'Keren teman-teman, aku ikut bantu sortir!', const Duration(days: 1, hours: 6)),
          m('c9_6', 'demo_user_10', 'Michelle Aurelia', null, 'Aku bantu labelin buku sesuai jenjang kelas ya.', const Duration(days: 1, hours: 5)),
          m('c9_7', 'demo_user_02', 'Nadia Putri', _aNadia, 'Total sudah terkumpul 120 buku!', const Duration(hours: 4), read: false),
          m('c9_8', 'demo_user_02', 'Nadia Putri', _aNadia, 'Buku donasi sudah terkumpul.', const Duration(hours: 3, minutes: 50), read: false),
        ],
      ),
      // 10. Gerakan Berbagi Kebaikan (Community — Owned by Me!, Unread 0, 8 msgs)
      DemoChatConversation(
        id: 'demo_conv_10',
        type: 'community',
        title: 'Gerakan Berbagi Kebaikan',
        communityId: 'demo_community_03',
        avatarAsset: _cBerbagi,
        unreadCount: 0,
        messages: [
          m('c10_1', 'me', 'Saya', null, 'Selamat datang di Gerakan Berbagi Kebaikan!', const Duration(days: 2, hours: 6), type: 'announcement'),
          m('c10_2', 'demo_user_05', 'Kevin Wijaya', null, 'Terima kasih sudah mempercayakan peran Admin!', const Duration(days: 2, hours: 5)),
          m('c10_3', 'demo_user_06', 'Citra Maharani', null, 'Siap bantu moderasi diskusi grup.', const Duration(days: 2, hours: 4)),
          m('c10_4', 'demo_user_07', 'Dimas Nugroho', null, 'Foto renovasi ruang belajar minggu lalu', const Duration(days: 1, hours: 10), type: 'image', image: _dRenovasi),
          m('c10_5', 'demo_user_08', 'Olivia Tan', null, 'Wah makin terang dan rapi kelasnya!', const Duration(days: 1, hours: 9)),
          m('c10_6', 'me', 'Saya', null, 'Renovasi Ruang Belajar', const Duration(days: 1, hours: 8), type: 'donation_share', shareCamp: 'demo_camp_03'),
          m('c10_7', 'demo_user_07', 'Dimas Nugroho', null, 'Semangat terus semuanya!', const Duration(hours: 12)),
          m('c10_8', 'demo_user_05', 'Kevin Wijaya', null, 'Ada yang mau ikut kegiatan besok?', const Duration(hours: 10)),
        ],
      ),
    ];
  }

  static List<DemoNotifEntry> notifications([DateTime? ref]) {
    final now = ref ?? DateTime.now();
    return [
      DemoNotifEntry(
        id: 'dn_01',
        type: 'friend_request',
        title: 'Permintaan Pertemanan',
        body: 'Salsabila Zahra mengirimkan permintaan pertemanan.',
        createdAt: now.subtract(const Duration(minutes: 15)),
      ),
      DemoNotifEntry(
        id: 'dn_02',
        type: 'new_message',
        title: 'Pesan dari Aditya Pratama',
        body: 'Besok kita ketemu di panti jam 09.00 ya!',
        createdAt: now.subtract(const Duration(minutes: 25)),
      ),
      DemoNotifEntry(
        id: 'dn_03',
        type: 'community_message',
        title: 'Komunitas Relawan Surabaya',
        body: 'Aditya: Jangan lupa kegiatan sosial hari Minggu!',
        createdAt: now.subtract(const Duration(minutes: 45)),
      ),
      DemoNotifEntry(
        id: 'dn_04',
        type: 'community_announcement',
        title: 'Pengumuman Komunitas',
        body: 'Sahabat Pendidikan Anak: Buku donasi sudah terkumpul.',
        createdAt: now.subtract(const Duration(hours: 4)),
      ),
      DemoNotifEntry(
        id: 'dn_05',
        type: 'friend_accepted',
        title: 'Pertemanan Diterima',
        body: 'Citra Maharani menerima permintaan pertemananmu.',
        createdAt: now.subtract(const Duration(hours: 7)),
        read: true,
      ),
      DemoNotifEntry(
        id: 'dn_06',
        type: 'donation_success',
        title: 'Update Donasi',
        body: 'Kampanye Bantuan Perlengkapan Sekolah mencapai 70% target.',
        createdAt: now.subtract(const Duration(days: 1)),
        read: true,
      ),
      DemoNotifEntry(
        id: 'dn_07',
        type: 'community_approved',
        title: 'Permintaan Bergabung Diterima',
        body: 'Kamu resmi bergabung ke Komunitas Relawan Surabaya.',
        createdAt: now.subtract(const Duration(days: 2)),
        read: true,
      ),
      DemoNotifEntry(
        id: 'dn_08',
        type: 'community_role',
        title: 'Promosi Peran',
        body: 'Kamu adalah Owner di komunitas Gerakan Berbagi Kebaikan.',
        createdAt: now.subtract(const Duration(days: 3)),
        read: true,
      ),
      DemoNotifEntry(
        id: 'dn_09',
        type: 'achievement_unlocked',
        title: 'Pencapaian Terbuka!',
        body: '[DEMO] Lencana "Sahabat Komunitas" siap dibagikan.',
        createdAt: now.subtract(const Duration(days: 4)),
        read: true,
      ),
      DemoNotifEntry(
        id: 'dn_10',
        type: 'announcement',
        title: 'Pemeliharaan Sistem Terjadwal',
        body: '[DEMO] Informasi pembaruan aplikasi Bantu Kita.',
        createdAt: now.subtract(const Duration(days: 5)),
        read: true,
      ),
    ];
  }

  /// 6 demo donation reminders sesuai spesifikasi pengujian.
  static List<DonationReminder> reminders([DateTime? ref]) {
    final now = ref ?? DateTime.now();
    return [
      DonationReminder(
        id: 'demo_rem_01',
        userId: 'me',
        title: 'Sedekah Subuh Harian',
        description: 'Pengingat harian untuk berbagi kebaikan di awal hari.',
        campaignTitle: 'Bantuan Perlengkapan Sekolah',
        frequency: ReminderFrequency.daily,
        timeHour: 0,
        timeMinute: 0,
        createdAt: now.subtract(const Duration(days: 10)),
      ),
      DonationReminder(
        id: 'demo_rem_02',
        userId: 'me',
        title: 'Jumat Berbagi',
        description: 'Rutin menyisihkan donasi setiap hari Jumat pagi.',
        campaignTitle: 'Paket Sembako untuk Panti',
        frequency: ReminderFrequency.weekly,
        selectedWeekdays: const [DateTime.friday],
        timeHour: 9,
        timeMinute: 0,
        lastRunAt: now.subtract(const Duration(days: 7)),
        history: [now.subtract(const Duration(days: 7))],
        createdAt: now.subtract(const Duration(days: 14)),
      ),
      DonationReminder(
        id: 'demo_rem_03',
        userId: 'me',
        title: 'Berbagi Senin & Kamis',
        description: 'Dukung kebutuhan makan bergizi anak dua kali seminggu.',
        campaignTitle: 'Program Makan Bergizi Anak',
        frequency: ReminderFrequency.weekly,
        selectedWeekdays: const [DateTime.monday, DateTime.thursday],
        timeHour: 19,
        timeMinute: 30,
        createdAt: now.subtract(const Duration(days: 8)),
      ),
      DonationReminder(
        id: 'demo_rem_04',
        userId: 'me',
        title: 'Donasi Awal Bulan',
        description: 'Alokasi bulanan setelah gajian untuk pendidikan anak.',
        campaignTitle: 'Bantuan Buku Bacaan Anak',
        frequency: ReminderFrequency.monthly,
        dayOfMonth: 1,
        timeHour: 8,
        timeMinute: 0,
        createdAt: now.subtract(const Duration(days: 30)),
      ),
      DonationReminder(
        id: 'demo_rem_05',
        userId: 'me',
        title: 'Tutup Bulan Berbagi',
        description:
            'Otomatis bergeser ke hari terakhir bulan (28/29/30) jika tanggal 31 tidak tersedia.',
        campaignTitle: 'Renovasi Ruang Belajar',
        frequency: ReminderFrequency.monthly,
        dayOfMonth: 31,
        monthlyOverflow: MonthlyOverflowPolicy.lastDay,
        timeHour: 20,
        timeMinute: 0,
        createdAt: now.subtract(const Duration(days: 20)),
      ),
      DonationReminder(
        id: 'demo_rem_06',
        userId: 'me',
        title: 'Kunjungan & Donasi Dua Mingguan',
        description: 'Setiap 2 minggu di hari Sabtu bersama relawan.',
        campaignTitle: 'Kebutuhan Peralatan Kesehatan',
        frequency: ReminderFrequency.custom,
        customInterval: 2,
        customUnit: CustomIntervalUnit.weeks,
        selectedWeekdays: const [DateTime.saturday],
        startDate: DateTime(now.year, now.month, now.day),
        timeHour: 10,
        timeMinute: 30,
        createdAt: now.subtract(const Duration(days: 5)),
      ),
    ];
  }
}
