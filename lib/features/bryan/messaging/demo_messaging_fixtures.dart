import 'package:flutter/foundation.dart';

/// Flag compile-time opsional: `--dart-define=DEMO_MODE=true`.
/// Mode demo juga bisa diaktifkan manual dari toggle di layar Messages untuk testing/demo.
/// Data demo **TIDAK PERNAH** ditulis ke production Firestore.
const bool kDefaultDemoMode = bool.fromEnvironment('DEMO_MODE');

class DemoFriend {
  final String uid;
  final String name;
  final String bio;
  final String avatarAsset;
  final String status; // friend | pending_received | none

  const DemoFriend({
    required this.uid,
    required this.name,
    required this.bio,
    required this.avatarAsset,
    required this.status,
  });
}

class DemoCommunity {
  final String id;
  final String name;
  final String description;
  final String category;
  final String imageAsset;
  final int memberCount;
  final String ownerName;
  final bool isPrivate;

  const DemoCommunity({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.imageAsset,
    required this.memberCount,
    required this.ownerName,
    this.isPrivate = false,
  });
}

class DemoNotification {
  final String id;
  final String type;
  final String title;
  final String body;
  final String timeLabel;
  final bool read;

  const DemoNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.timeLabel,
    this.read = false,
  });
}

class DemoDonationShare {
  final String id;
  final String shareType; // campaign | need | orphanage
  final String title;
  final String organizer;
  final String imageAsset;
  final int collected;
  final int target;
  final String statusLabel;

  const DemoDonationShare({
    required this.id,
    required this.shareType,
    required this.title,
    required this.organizer,
    required this.imageAsset,
    required this.collected,
    required this.target,
    this.statusLabel = 'Berjalan',
  });
}

class DemoMessage {
  final String id;
  final String senderId;
  final String senderName;
  final String? senderAvatarAsset;
  final String text;
  final DateTime createdAt;
  final bool isMe;
  final bool isRead;
  final String messageType; // text | image | donation_share | announcement
  final String? imageAsset;
  final DemoDonationShare? shareCard;

  const DemoMessage({
    required this.id,
    required this.senderId,
    required this.senderName,
    this.senderAvatarAsset,
    required this.text,
    required this.createdAt,
    required this.isMe,
    this.isRead = true,
    this.messageType = 'text',
    this.imageAsset,
    this.shareCard,
  });
}

class DemoConversation {
  final String id;
  final String type; // direct | orphanage | community
  final String title;
  final String subtitle;
  final String avatarAsset;
  final bool isOnline;
  final bool isPinned;
  final int memberCount;
  int unreadCount;
  final List<DemoMessage> messages;

  DemoConversation({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.avatarAsset,
    this.isOnline = false,
    this.isPinned = false,
    this.memberCount = 2,
    this.unreadCount = 0,
    required this.messages,
  });

  String get lastMessagePreview {
    if (messages.isEmpty) return 'Belum ada pesan';
    final last = messages.last;
    if (last.messageType == 'image') return '📷 Foto';
    if (last.messageType == 'donation_share') {
      return '❤️ Membagikan campaign donasi';
    }
    return last.text;
  }

  DateTime get lastTime =>
      messages.isEmpty ? DateTime.now() : messages.last.createdAt;
}

/// Fixture demo terisolasi (tepat 3 contoh per kategori).
class DemoMessagingFixtures {
  DemoMessagingFixtures._();

  static const String assetAditya = 'assets/demo/avatars/aditya.jpg';
  static const String assetNadia = 'assets/demo/avatars/nadia.jpg';
  static const String assetRizky = 'assets/demo/avatars/rizky.jpg';
  static const String assetKasihBunda = 'assets/demo/orphanages/kasih_bunda.jpg';
  static const String assetRelawanSby =
      'assets/demo/communities/relawan_surabaya.jpg';
  static const String assetSahabatPendidikan =
      'assets/demo/communities/sahabat_pendidikan.jpg';
  static const String assetBerbagiKebaikan =
      'assets/demo/communities/berbagi_kebaikan.jpg';
  static const String assetPerlengkapanSekolah =
      'assets/demo/donations/perlengkapan_sekolah.jpg';
  static const String assetPaketSembako =
      'assets/demo/donations/paket_sembako.jpg';
  static const String assetRenovasiKelas =
      'assets/demo/donations/renovasi_ruang_belajar.jpg';

  /// 3 Teman Demo
  static const List<DemoFriend> friends = [
    DemoFriend(
      uid: 'demo_user_aditya',
      name: 'Aditya Pratama',
      bio: 'Relawan pendidikan & kegiatan sosial Surabaya',
      avatarAsset: assetAditya,
      status: 'friend',
    ),
    DemoFriend(
      uid: 'demo_user_nadia',
      name: 'Nadia Putri',
      bio: 'Aktif berbagi untuk anak-anak panti asuhan',
      avatarAsset: assetNadia,
      status: 'pending_received',
    ),
    DemoFriend(
      uid: 'demo_user_rizky',
      name: 'Rizky Saputra',
      bio: 'Donatur rutin & fotografer dokumentasi sosial',
      avatarAsset: assetRizky,
      status: 'none',
    ),
  ];

  /// 3 Komunitas Demo
  static const List<DemoCommunity> communities = [
    DemoCommunity(
      id: 'demo_comm_sby',
      name: 'Komunitas Relawan Surabaya',
      description:
          'Wadah kolaborasi relawan di Surabaya untuk berbagi sembako & kunjungan panti.',
      category: 'Kegiatan Sosial',
      imageAsset: assetRelawanSby,
      memberCount: 128,
      ownerName: 'Aditya Pratama',
    ),
    DemoCommunity(
      id: 'demo_comm_edu',
      name: 'Sahabat Pendidikan Anak',
      description:
          'Menggalang buku, alat tulis, dan beasiswa kecil bagi anak panti asuhan.',
      category: 'Pendidikan',
      imageAsset: assetSahabatPendidikan,
      memberCount: 84,
      ownerName: 'Nadia Putri',
    ),
    DemoCommunity(
      id: 'demo_comm_kind',
      name: 'Gerakan Berbagi Kebaikan',
      description:
          'Komunitas donatur rutin lintas kota dengan pelaporan transparan.',
      category: 'Panti Asuhan',
      imageAsset: assetBerbagiKebaikan,
      memberCount: 215,
      ownerName: 'Rizky Saputra',
      isPrivate: true,
    ),
  ];

  /// 3 Notifikasi Demo
  static const List<DemoNotification> notifications = [
    DemoNotification(
      id: 'demo_notif_1',
      type: 'donation_success',
      title: '[DEMO] Donasi Tercatat',
      body: 'Selamat! Donasi kamu berhasil dicatat.',
      timeLabel: 'Baru saja',
    ),
    DemoNotification(
      id: 'demo_notif_2',
      type: 'friend_request',
      title: '[DEMO] Permintaan Pertemanan',
      body: 'Aditya Pratama mengirimkan permintaan pertemanan.',
      timeLabel: '12 menit lalu',
    ),
    DemoNotification(
      id: 'demo_notif_3',
      type: 'community_announcement',
      title: '[DEMO] Pengumuman Komunitas',
      body: 'Komunitas Relawan Surabaya memiliki pengumuman baru.',
      timeLabel: '1 jam lalu',
      read: true,
    ),
  ];

  /// 3 Preview Donation Sharing Cards
  static const List<DemoDonationShare> donationShares = [
    DemoDonationShare(
      id: 'demo_camp_sekolah',
      shareType: 'campaign',
      title: 'Bantuan Perlengkapan Sekolah',
      organizer: 'Sahabat Pendidikan Anak',
      imageAsset: assetPerlengkapanSekolah,
      collected: 8500000,
      target: 12000000,
      statusLabel: 'Aktif • 9 hari lagi',
    ),
    DemoDonationShare(
      id: 'demo_camp_sembako',
      shareType: 'need',
      title: 'Paket Sembako untuk Panti',
      organizer: 'Panti Asuhan Kasih Bunda',
      imageAsset: assetPaketSembako,
      collected: 4200000,
      target: 6000000,
      statusLabel: 'Mendesak • 5 hari lagi',
    ),
    DemoDonationShare(
      id: 'demo_camp_renovasi',
      shareType: 'campaign',
      title: 'Renovasi Ruang Belajar',
      organizer: 'Cahaya Pendidikan',
      imageAsset: assetRenovasiKelas,
      collected: 36500000,
      target: 50000000,
      statusLabel: 'Aktif • 14 hari lagi',
    ),
  ];

  /// 3 Conversation Demo sesuai permintaan prompt
  static List<DemoConversation> buildConversations() {
    final now = DateTime.now();
    return [
      DemoConversation(
        id: 'demo_conv_aditya',
        type: 'direct',
        title: 'Aditya Pratama',
        subtitle: 'Online • Teman',
        avatarAsset: assetAditya,
        isOnline: true,
        isPinned: true,
        unreadCount: 1,
        messages: [
          DemoMessage(
            id: 'm1',
            senderId: 'demo_user_aditya',
            senderName: 'Aditya Pratama',
            senderAvatarAsset: assetAditya,
            text:
                'Halo! Besok kita ikut kegiatan relawan di panti asuhan, yuk?',
            createdAt: now.subtract(const Duration(minutes: 25)),
            isMe: false,
          ),
          DemoMessage(
            id: 'm2',
            senderId: 'me',
            senderName: 'Saya',
            text: 'Boleh banget! Kegiatannya mulai jam berapa?',
            createdAt: now.subtract(const Duration(minutes: 22)),
            isMe: true,
          ),
          DemoMessage(
            id: 'm3',
            senderId: 'demo_user_aditya',
            senderName: 'Aditya Pratama',
            senderAvatarAsset: assetAditya,
            text: 'Jam 09.00 pagi. Nanti aku kirim detailnya ya!',
            createdAt: now.subtract(const Duration(minutes: 18)),
            isMe: false,
            isRead: false,
          ),
        ],
      ),
      DemoConversation(
        id: 'demo_conv_panti',
        type: 'orphanage',
        title: 'Panti Asuhan Kasih Bunda',
        subtitle: 'Panti Asuhan Terverifikasi • Demo',
        avatarAsset: assetKasihBunda,
        isOnline: true,
        unreadCount: 2,
        messages: [
          DemoMessage(
            id: 'p1',
            senderId: 'demo_panti_kasih',
            senderName: 'Panti Asuhan Kasih Bunda',
            senderAvatarAsset: assetKasihBunda,
            text:
                'Selamat siang! Terima kasih sudah menghubungi Panti Kasih Bunda.',
            createdAt: now.subtract(const Duration(hours: 2, minutes: 10)),
            isMe: false,
          ),
          DemoMessage(
            id: 'p2',
            senderId: 'me',
            senderName: 'Saya',
            text: 'Apakah saat ini ada kebutuhan mendesak yang bisa dibantu?',
            createdAt: now.subtract(const Duration(hours: 2, minutes: 6)),
            isMe: true,
          ),
          DemoMessage(
            id: 'p3',
            senderId: 'demo_panti_kasih',
            senderName: 'Panti Asuhan Kasih Bunda',
            senderAvatarAsset: assetKasihBunda,
            text:
                'Saat ini kami membutuhkan perlengkapan sekolah untuk anak-anak.',
            createdAt: now.subtract(const Duration(hours: 2, minutes: 2)),
            isMe: false,
            isRead: false,
          ),
          DemoMessage(
            id: 'p4',
            senderId: 'demo_panti_kasih',
            senderName: 'Panti Asuhan Kasih Bunda',
            senderAvatarAsset: assetKasihBunda,
            text: 'Bantuan Perlengkapan Sekolah',
            createdAt: now.subtract(const Duration(hours: 2)),
            isMe: false,
            isRead: false,
            messageType: 'donation_share',
            shareCard: donationShares.first,
          ),
        ],
      ),
      DemoConversation(
        id: 'demo_conv_komunitas',
        type: 'community',
        title: 'Komunitas Relawan Surabaya',
        subtitle: '128 Anggota • Demo',
        avatarAsset: assetRelawanSby,
        memberCount: 128,
        unreadCount: 1,
        messages: [
          DemoMessage(
            id: 'c1',
            senderId: 'demo_admin_sby',
            senderName: 'Aditya Pratama (Admin)',
            senderAvatarAsset: assetAditya,
            text:
                'Halo semuanya! Minggu ini kita akan mengadakan kegiatan berbagi sembako.',
            createdAt: now.subtract(const Duration(days: 1, hours: 3)),
            isMe: false,
            messageType: 'announcement',
          ),
          DemoMessage(
            id: 'c2',
            senderId: 'demo_member_nadia',
            senderName: 'Nadia Putri',
            senderAvatarAsset: assetNadia,
            text: 'Wah menarik! Lokasi kegiatannya di mana?',
            createdAt: now.subtract(const Duration(days: 1, hours: 2, minutes: 45)),
            isMe: false,
          ),
          DemoMessage(
            id: 'c3',
            senderId: 'demo_admin_sby',
            senderName: 'Aditya Pratama (Admin)',
            senderAvatarAsset: assetAditya,
            text:
                'Nanti detail lokasi dan jadwalnya kami bagikan di sini ya.',
            createdAt: now.subtract(const Duration(days: 1, hours: 2, minutes: 30)),
            isMe: false,
            isRead: false,
          ),
        ],
      ),
    ];
  }
}

/// Controller lokal in-memory untuk Demo Mode (tidak menyentuh Firestore).
class DemoMessagingController extends ChangeNotifier {
  DemoMessagingController._() {
    conversations = DemoMessagingFixtures.buildConversations();
  }

  static final DemoMessagingController instance = DemoMessagingController._();

  bool demoMode = kDefaultDemoMode;
  late List<DemoConversation> conversations;

  int get totalUnread =>
      conversations.fold<int>(0, (sum, c) => sum + c.unreadCount);

  void setDemoMode(bool value) {
    if (demoMode == value) return;
    demoMode = value;
    notifyListeners();
  }

  void markRead(String conversationId) {
    for (final c in conversations) {
      if (c.id == conversationId && c.unreadCount > 0) {
        c.unreadCount = 0;
        notifyListeners();
      }
    }
  }

  void sendText(String conversationId, String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    final conv = conversations.firstWhere((c) => c.id == conversationId);
    conv.messages.add(
      DemoMessage(
        id: 'local_${DateTime.now().microsecondsSinceEpoch}',
        senderId: 'me',
        senderName: 'Saya',
        text: trimmed,
        createdAt: DateTime.now(),
        isMe: true,
      ),
    );
    notifyListeners();
  }

  void sendShare(String conversationId, DemoDonationShare share) {
    final conv = conversations.firstWhere((c) => c.id == conversationId);
    conv.messages.add(
      DemoMessage(
        id: 'share_${DateTime.now().microsecondsSinceEpoch}',
        senderId: 'me',
        senderName: 'Saya',
        text: share.title,
        createdAt: DateTime.now(),
        isMe: true,
        messageType: 'donation_share',
        shareCard: share,
      ),
    );
    notifyListeners();
  }
}
