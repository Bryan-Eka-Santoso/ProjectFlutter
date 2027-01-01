import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../data/dummy_data.dart' show OrphanageNeed, DonationCampaign;

typedef Data = Map<String, dynamic>;

String str(Data m, String k, [String fallback = '']) =>
    m[k] is String ? m[k] as String : fallback;
int integer(Data m, String k) => m[k] is num ? (m[k] as num).toInt() : 0;
double? decimal(Data m, String k) => (m[k] is num) ? (m[k] as num).toDouble() : null;
DateTime? firestoreDate(dynamic value) => value is Timestamp ? value.toDate() : null;
List<String> urls(Data m, String k) =>
    (m[k] is List ? (m[k] as List).whereType<String>() : <String>[]).toList();
int remainingDays(DateTime? deadline) {
  if (deadline == null) return 0;
  final now = DateTime.now();
  final days = DateTime(deadline.year, deadline.month, deadline.day)
      .difference(DateTime(now.year, now.month, now.day)).inDays;
  return days < 0 ? 0 : days;
}
String rupiah(int value) {
  final digits = value.toString();
  final separated = digits.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.');
  return 'Rp$separated';
}
String dateLabel(DateTime? date) => date == null ? 'Belum tersedia' :
    '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

class Orphanage {
  final String id, ownerUid, name, address, description, photoUrl;
  final double? lat, lng;
  final bool verified;
  const Orphanage({required this.id, required this.ownerUid, required this.name,
    required this.address, required this.description, required this.photoUrl,
    this.lat, this.lng, required this.verified});

  factory Orphanage.fromDoc(DocumentSnapshot<Data> doc) {
    final m = doc.data() ?? {};
    return Orphanage(id: doc.id, ownerUid: str(m, 'ownerUid'),
      name: str(m, 'name'), address: str(m, 'address'),
      description: str(m, 'description'), photoUrl: str(m, 'photoUrl'),
      lat: decimal(m, 'lat'), lng: decimal(m, 'lng'), verified: m['verified'] == true);
  }
}

/// Subtype untuk kompatibilitas NeedCard dan route lama tanpa mengambil daftar dummy.
class NeedRecord extends OrphanageNeed {
  final String orphanageId, description, photoBase64;
  final DateTime? deadline;
  final bool verified;
  final List<String> mediaUrls;
  NeedRecord({required String id, required this.orphanageId, required String orphanageName,
    required String title, required String period, required int collectedQty,
    required int targetQty, required String unit, required int pricePerUnit,
    required String location, required this.description, required this.deadline,
    required this.verified, required this.mediaUrls, this.photoBase64 = ''})
    : super(id: id, orphanageName: orphanageName, title: title, period: period,
        collectedQty: collectedQty, targetQty: targetQty, unit: unit, pricePerUnit: pricePerUnit,
        location: location, daysLeft: remainingDays(deadline));

  @override
  double get progress => targetQty <= 0 ? 0.0 : (collectedQty / targetQty).clamp(0.0, 1.0).toDouble();

  factory NeedRecord.fromDoc(DocumentSnapshot<Data> doc, Orphanage? orphanage) {
    final m = doc.data() ?? {};
    return NeedRecord(id: doc.id, orphanageId: str(m, 'orphanageId'),
      orphanageName: orphanage?.name ?? str(m, 'orphanageName', 'Panti Asuhan'),
      title: str(m, 'title'), period: str(m, 'period'),
      collectedQty: integer(m, 'collectedQty'), targetQty: integer(m, 'targetQty'),
      unit: str(m, 'unit'), pricePerUnit: integer(m, 'pricePerUnit'),
      location: orphanage?.address ?? str(m, 'location'),
      description: str(m, 'description'), deadline: firestoreDate(m['deadline']),
      verified: orphanage?.verified ?? false, mediaUrls: urls(m, 'mediaUrls'),
      photoBase64: str(m, 'photoBase64'));
  }
}

/// Kontrak ke Matthew: subtype DonationCampaign agar route lama tetap kompatibel.
/// Checkout wajib mengenali targetType / targetId dan update 'needs', bukan 'campaigns'.
class NeedCheckoutTarget extends DonationCampaign {
  final String targetType = 'need';
  final String targetId;
  final int pricePerUnit;
  NeedCheckoutTarget(NeedRecord need) : targetId = need.id, pricePerUnit = need.pricePerUnit,
    super(id: need.id, title: need.title, organizer: need.orphanageName,
      category: 'Kebutuhan Panti', collected: need.collectedQty * need.pricePerUnit,
      target: need.targetQty * need.pricePerUnit, donorCount: 0, daysLeft: need.daysLeft,
      description: need.description, coverIcon: Icons.inventory_2_rounded,
      coverColor: const Color(0xFF1570EF));
}

class OrphanagePost {
  final String id, orphanageId, description, photoBase64;
  final List<String> mediaUrls;
  final DateTime? createdAt;
  OrphanagePost.fromDoc(DocumentSnapshot<Data> doc)
    : id = doc.id, orphanageId = str(doc.data()!, 'orphanageId'),
      description = str(doc.data()!, 'description'), mediaUrls = urls(doc.data()!, 'mediaUrls'),
      photoBase64 = str(doc.data()!, 'photoBase64'),
      createdAt = firestoreDate(doc.data()!['createdAt']);
}
class DisbursementRecord {
  final String id, campaignId, description, receiptUrl, receiptBase64;
  final int amount;
  final DateTime? date;
  DisbursementRecord.fromDoc(DocumentSnapshot<Data> doc)
    : id = doc.id, campaignId = str(doc.data()!, 'campaignId'),
      description = str(doc.data()!, 'description'), receiptUrl = str(doc.data()!, 'receiptUrl'),
      receiptBase64 = str(doc.data()!, 'receiptBase64'),
      amount = integer(doc.data()!, 'amount'), date = firestoreDate(doc.data()!['date']);
}
class ActivityReport {
  final String id, campaignId, title, description, photoBase64;
  final List<String> photoUrls;
  final DateTime? date;
  ActivityReport.fromDoc(DocumentSnapshot<Data> doc)
    : id = doc.id, campaignId = str(doc.data()!, 'campaignId'),
      title = str(doc.data()!, 'title'), description = str(doc.data()!, 'description'),
      photoUrls = urls(doc.data()!, 'photoUrls'), photoBase64 = str(doc.data()!, 'photoBase64'),
      date = firestoreDate(doc.data()!['date']);
}
class CampaignSummary {
  final String id, title, organizerId, organizerName;
  final int collected, donorCount;
  CampaignSummary.fromDoc(DocumentSnapshot<Data> doc)
    : id = doc.id, title = str(doc.data()!, 'title'),
      organizerId = str(doc.data()!, 'organizerId'),
      organizerName = str(doc.data()!, 'organizerName'),
      collected = integer(doc.data()!, 'collected'), donorCount = integer(doc.data()!, 'donorCount');
}

/// Hanya informasi yang boleh ditampilkan di halaman publik.
class PublicDonation {
  final String displayName, prayer;
  final int amount;
  final DateTime? paidAt;
  const PublicDonation({required this.displayName, required this.prayer,
    required this.amount, required this.paidAt});
}
