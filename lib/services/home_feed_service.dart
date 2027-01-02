import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../data/dummy_data.dart' show DonationCampaign;
import '../models/orphanage.dart' show remainingDays;

/// Pembacaan kampanye pilihan dari Firestore untuk Beranda (read-only).
///
/// Koleksi `campaigns` dimiliki Matthew; service ini menjaga agar `HomeScreen`
/// tidak melakukan query Firestore langsung dari widget.
class HomeFeedService {
  HomeFeedService({FirebaseFirestore? db, FirebaseAuth? auth})
    : _db = db ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;
  static final Map<String, DonationCampaign?> _campaignCache = {};

  Future<DonationCampaign?> getCampaignById(String id) async {
    if (id.isEmpty || _auth.currentUser == null) return null;
    if (_campaignCache.containsKey(id)) return _campaignCache[id];
    final doc = await _db.collection('campaigns').doc(id).get();
    final result = doc.exists ? campaignFromDoc(doc) : null;
    _campaignCache[id] = result;
    return result;
  }

  /// Ambil organizerId mentah dari dokumen campaign untuk resolusi Chat Penyelenggara.
  Future<({String organizerId, String organizerName, DonationCampaign campaign})?>
      getCampaignWithOrganizer(String id) async {
    if (id.isEmpty || _auth.currentUser == null) return null;
    final doc = await _db.collection('campaigns').doc(id).get();
    if (!doc.exists) return null;
    final d = doc.data() ?? const <String, dynamic>{};
    final camp = campaignFromDoc(doc);
    _campaignCache[id] = camp;
    return (
      organizerId: d['organizerId'] as String? ?? '',
      organizerName: d['organizerName'] as String? ?? camp.organizer,
      campaign: camp,
    );
  }

  Stream<List<DonationCampaign>> watchFeaturedCampaigns({int limit = 5}) {
    if (_auth.currentUser == null) return Stream.value(const []);
    return _db.collection('campaigns').snapshots().map((snap) {
      final list = snap.docs.map(campaignFromDoc).toList();
      list.sort((a, b) => b.collected.compareTo(a.collected));
      return list.take(limit).toList();
    });
  }

  static DonationCampaign campaignFromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? const <String, dynamic>{};
    final category = data['category'] as String? ?? 'Kegiatan Sosial';
    final deadline = data['deadline'] is Timestamp
        ? (data['deadline'] as Timestamp).toDate()
        : null;
    final style = _styleForCategory(category);
    return DonationCampaign(
      id: doc.id,
      title: data['title'] as String? ?? 'Kampanye Donasi',
      organizer: data['organizerName'] as String? ?? 'Penggalang Dana',
      category: category,
      collected: (data['collected'] as num?)?.toInt() ?? 0,
      target: (data['target'] as num?)?.toInt() ?? 1,
      donorCount: (data['donorCount'] as num?)?.toInt() ?? 0,
      daysLeft: remainingDays(deadline),
      description: data['description'] as String? ?? '',
      coverIcon: style.icon,
      coverColor: style.color,
    );
  }

  static ({IconData icon, Color color}) _styleForCategory(String category) {
    switch (category) {
      case 'Bencana Alam':
        return (icon: Icons.volcano_rounded, color: const Color(0xFFF04438));
      case 'Balita & Anak':
        return (icon: Icons.child_care_rounded, color: const Color(0xFFF79009));
      case 'Kesehatan':
        return (
          icon: Icons.medical_services_rounded,
          color: const Color(0xFF12B76A),
        );
      case 'Pendidikan':
        return (icon: Icons.school_rounded, color: const Color(0xFF1570EF));
      case 'Lingkungan':
        return (icon: Icons.eco_rounded, color: const Color(0xFF16B364));
      case 'Modal Bisnis':
        return (icon: Icons.storefront_rounded, color: const Color(0xFF0BA5EC));
      case 'Panti Asuhan':
        return (icon: Icons.home_rounded, color: const Color(0xFFEE46BC));
      default:
        return (
          icon: Icons.volunteer_activism_rounded,
          color: const Color(0xFF7A5AF8),
        );
    }
  }
}
