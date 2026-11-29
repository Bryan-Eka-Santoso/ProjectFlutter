import 'package:flutter/material.dart';

class DonationCategory {
  final String name;
  final IconData icon;
  final Color color;

  const DonationCategory({
    required this.name,
    required this.icon,
    required this.color,
  });
}

class DonationCampaign {
  final String id;
  final String title;
  final String organizer;
  final String category;
  final int collected;
  final int target;
  final int donorCount;
  final int daysLeft;
  final String description;
  final IconData coverIcon;
  final Color coverColor;

  const DonationCampaign({
    required this.id,
    required this.title,
    required this.organizer,
    required this.category,
    required this.collected,
    required this.target,
    required this.donorCount,
    required this.daysLeft,
    required this.description,
    required this.coverIcon,
    required this.coverColor,
  });

  double get progress => (collected / target).clamp(0.0, 1.0);
}

class OrphanageNeed {
  final String id;
  final String orphanageName;
  final String title;
  final String period;
  final int collectedQty;
  final int targetQty;
  final String unit;
  final int pricePerUnit;
  final int daysLeft;
  final String location;

  const OrphanageNeed({
    required this.id,
    required this.orphanageName,
    required this.title,
    required this.period,
    required this.collectedQty,
    required this.targetQty,
    required this.unit,
    required this.pricePerUnit,
    required this.daysLeft,
    required this.location,
  });

  double get progress => (collectedQty / targetQty).clamp(0.0, 1.0);
}

class DonorItem {
  final String name;
  final int amount;
  final String date;
  final String prayer;

  const DonorItem({
    required this.name,
    required this.amount,
    required this.date,
    required this.prayer,
  });
}

class ChatThread {
  final String id;
  final String title;
  final String lastMessage;
  final String time;
  final bool isCommunity;
  final int unreadCount;

  const ChatThread({
    required this.id,
    required this.title,
    required this.lastMessage,
    required this.time,
    required this.isCommunity,
    this.unreadCount = 0,
  });
}

class DummyData {
  static const String userName = 'Bryan Eka Santoso';
  static const String userEmail = 'akunbantukita@gmail.com';
  static const String userPhone = '081234512345';
  static const String orphanageName = 'Panti Asuhan Sejahtera';

  static const List<DonationCategory> categories = [
    DonationCategory(
      name: 'Bencana Alam',
      icon: Icons.volcano_rounded,
      color: Color(0xFFF04438),
    ),
    DonationCategory(
      name: 'Balita & Anak',
      icon: Icons.child_care_rounded,
      color: Color(0xFFF79009),
    ),
    DonationCategory(
      name: 'Kesehatan',
      icon: Icons.medical_services_rounded,
      color: Color(0xFF12B76A),
    ),
    DonationCategory(
      name: 'Pendidikan',
      icon: Icons.school_rounded,
      color: Color(0xFF1570EF),
    ),
    DonationCategory(
      name: 'Lingkungan',
      icon: Icons.eco_rounded,
      color: Color(0xFF16B364),
    ),
    DonationCategory(
      name: 'Kegiatan Sosial',
      icon: Icons.volunteer_activism_rounded,
      color: Color(0xFF7A5AF8),
    ),
    DonationCategory(
      name: 'Modal Bisnis',
      icon: Icons.storefront_rounded,
      color: Color(0xFF0BA5EC),
    ),
    DonationCategory(
      name: 'Panti Asuhan',
      icon: Icons.home_rounded,
      color: Color(0xFFEE46BC),
    ),
  ];

  static const List<DonationCampaign> campaigns = [
    DonationCampaign(
      id: 'camp-1',
      title: 'Bersama Hadirkan Harapan di Ruang Kelas',
      organizer: 'Cahaya Pendidikan',
      category: 'Pendidikan',
      collected: 120170000,
      target: 150000000,
      donorCount: 11234,
      daysLeft: 10,
      description:
          'Bantu renovasi ruang kelas, pengecatan, dan pemasangan jendela serta pintu sekolah bagi anak-anak di daerah pelosok agar mereka bisa belajar dengan aman dan nyaman.',
      coverIcon: Icons.school_rounded,
      coverColor: Color(0xFF1570EF),
    ),
    DonationCampaign(
      id: 'camp-2',
      title: 'Bantu Pangan & Gizi Anak Panti Asuhan',
      organizer: 'Panti Asuhan Sejahtera',
      category: 'Panti Asuhan',
      collected: 45800000,
      target: 60000000,
      donorCount: 2410,
      daysLeft: 14,
      description:
          'Pemenuhan kebutuhan pangan harian, beras, minyak goreng, dan susu bergizi untuk 40 anak asuh di Panti Asuhan Sejahtera.',
      coverIcon: Icons.home_rounded,
      coverColor: Color(0xFF0BA5EC),
    ),
    DonationCampaign(
      id: 'camp-3',
      title: 'Tanggap Darurat Korban Banjir & Longsor',
      organizer: 'Aksi Peduli Nusantara',
      category: 'Bencana Alam',
      collected: 89500000,
      target: 120000000,
      donorCount: 5320,
      daysLeft: 6,
      description:
          'Penyaluran logistik, obat-obatan, selimut, dan air bersih untuk warga terdampak bencana alam.',
      coverIcon: Icons.volcano_rounded,
      coverColor: Color(0xFFF04438),
    ),
  ];

  static const List<OrphanageNeed> orphanageNeeds = [
    OrphanageNeed(
      id: 'need-1',
      orphanageName: 'Panti Asuhan Sejahtera',
      title: 'Kebutuhan Minyak Goreng 10 Liter',
      period: 'Bulan Januari 2026',
      collectedQty: 7,
      targetQty: 10,
      unit: 'L',
      pricePerUnit: 17000,
      daysLeft: 13,
      location: 'Surabaya, Jawa Timur (1.2 km)',
    ),
    OrphanageNeed(
      id: 'need-2',
      orphanageName: 'Panti Asuhan Harapan Mulia',
      title: 'Kebutuhan Beras Premium 50 Kg',
      period: 'Bulan Januari 2026',
      collectedQty: 32,
      targetQty: 50,
      unit: 'Kg',
      pricePerUnit: 15000,
      daysLeft: 9,
      location: 'Surabaya, Jawa Timur (2.8 km)',
    ),
  ];

  static const List<DonorItem> donors = [
    DonorItem(
      name: 'Andi Pratama',
      amount: 1000000,
      date: '25 Februari 2025',
      prayer: 'Semoga ruang kelasnya segera selesai dan anak-anak makin semangat belajar.',
    ),
    DonorItem(
      name: 'Nadira Alviana',
      amount: 250000,
      date: '24 Februari 2025',
      prayer: 'Semoga menjadi berkah untuk adik-adik semua. Aamiin.',
    ),
    DonorItem(
      name: 'Orang Baik (Anonim)',
      amount: 500000,
      date: '22 Februari 2025',
      prayer: 'Tetap semangat meraih cita-cita ya adik-adik!',
    ),
    DonorItem(
      name: 'Rizky Ramadhan',
      amount: 150000,
      date: '20 Februari 2025',
      prayer: 'Semoga dilancarkan segala urusan pembangunannya.',
    ),
  ];

  static const List<ChatThread> directChats = [
    ChatThread(
      id: 'chat-panti',
      title: 'Panti Asuhan Sejahtera',
      lastMessage: 'Pagi, bisa kak. Rencananya di tanggal berapa ya?',
      time: '06.50',
      isCommunity: false,
      unreadCount: 1,
    ),
    ChatThread(
      id: 'chat-nadira',
      title: 'Nadira Alviana',
      lastMessage: 'Okayyy, sampai ketemu di lokasi panti ya!',
      time: '08.30',
      isCommunity: false,
    ),
    ChatThread(
      id: 'chat-rizky',
      title: 'Rizky Ramadhan',
      lastMessage: 'Pernah ke panti ini kah?',
      time: '08.24',
      isCommunity: false,
    ),
  ];

  static const List<ChatThread> communityChats = [
    ChatThread(
      id: 'comm-dk',
      title: 'Komunitas R. DariKita',
      lastMessage: 'Nadia Alviana: Senang banget liat anak-anak menikmati makanannya',
      time: '08.45',
      isCommunity: true,
      unreadCount: 3,
    ),
    ChatThread(
      id: 'comm-sby',
      title: 'Relawan Surabaya Peduli',
      lastMessage: 'Rizky Ramadhan: Jadwal kunjungan ke Panti Asuhan Sejahtera',
      time: '08.24',
      isCommunity: true,
    ),
    ChatThread(
      id: 'comm-aksi',
      title: 'Aksi Peduli Nusantara',
      lastMessage: 'Update pengiriman logistik tahap 2',
      time: 'Kemarin',
      isCommunity: true,
    ),
  ];

  static String formatRupiah(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      final reverseIndex = str.length - i;
      buffer.write(str[i]);
      if (reverseIndex > 1 && reverseIndex % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp$buffer';
  }
}
