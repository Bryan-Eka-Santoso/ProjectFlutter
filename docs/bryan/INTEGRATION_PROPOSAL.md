# Integration Proposal — Fitur Bryan (Bantu Kita)

Dokumen ini menjelaskan titik integrasi minimal tanpa memodifikasi kode milik **Vincent**, **Gilbert**, atau **Matthew** secara langsung.

## 1. Untuk Vincent (Shared Security Rules & Auth)
- **File**: `firestore.rules`
- **Aksi**: Review dan gabungkan secara additive patch di [`docs/bryan/firestore_rules_proposal.txt`](./firestore_rules_proposal.txt) untuk koleksi baru Bryan (`user_social_profiles`, `friendships`, `user_blocks`, `communities`, `community_reports`, `user_notification_prefs`, `donation_reminders`, `chats/{id}/typing`, serta perluasan `edit/reactions/pinned` pada `messages`).
- **Catatan**: `users/{uid}` dan `settings` milik Vincent **tidak diubah sama sekali**. Semua preferensi sosial & notifikasi Bryan disimpan di koleksi terpisah.

## 2. Untuk Gilbert (Tombol "Kirim Pesan" di Profile Panti)
- **File**: `lib/screens/orphanage/orphanage_profile_screen.dart`
- **Perubahan minimal** (di bawah tombol `Lihat panti sekitar`):
  ```dart
  import '../../features/bryan/shared/bryan_widgets.dart';
  // ...
  if (!owner && uid != null) ...[
    const SizedBox(height: 8),
    ChatWithOrphanageButton(
      ownerUid: p.ownerUid,
      orphanageName: p.name,
      label: 'Kirim Pesan',
    ),
  ],
  ```
- Jika `p.ownerUid` kosong, tombol otomatis menampilkan pesan `"Pengelola panti belum dapat dihubungi."` tanpa membuka chat yang salah.
- Saat ini tombol tersebut sudah aktif di kartu **Panti Terdekat** pada `HomeScreen` milik Bryan tanpa menyentuh file Gilbert.

## 3. Untuk Matthew (Tombol "Share" & "Chat Penyelenggara" di Detail Donasi)
- **File**: `lib/screens/donation/donation_detail_screen.dart`
- **Perubahan minimal** (tidak mengubah business logic / checkout Matthew):
  ```dart
  import '../../features/bryan/shared/donation_organizer_chat_button.dart';

  // 1) Di AppBar actions DonationDetailScreen:
  actions: [
    BantuKitaDonationShareButton(
      campaignId: campaign.id,
      title: campaign.title,
      organizer: campaign.organizer,
    ),
  ],

  // 2) Di bottomNavigationBar DonationDetailScreen (sebelah Donasi Sekarang):
  Row(
    children: [
      Expanded(
        child: ChatOrganizerButton(
          campaignId: campaign.id,
          label: 'Chat Penyelenggara',
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(
            context,
            '/donation-checkout',
            arguments: campaign,
          ),
          child: Text(context.tr('Donasi Sekarang', 'Donate Now')),
        ),
      ),
    ],
  )
  ```
  - `BantuKitaDonationShareButton` membuka **Share Destination Bottom Sheet** (judul **"Bagikan Donasi"**, preview campaign, search bar, multi-select **Komunitasku** / **Chat Terbaru** / **Teman & Pengguna**, caption opsional keyboard-aware, dan tombol **`Kirim (N)`** dengan konfirmasi backend).
  - `ChatOrganizerButton` menggunakan `OrganizerChatResolver` untuk me-resolve `organizerId` (cek `orphanages` Gilbert terlebih dahulu, lalu `profiles` Vincent), mencegah chat ke diri sendiri atau duplikasi room, lalu langsung membuka `/chat-detail` dengan banner konteks campaign & draft pesan (tanpa mengirim otomatis).
- **Notifikasi donasi lunas (`paid`)**:
  ```dart
  import 'package:myapp/services/notification_service.dart';

  await createNotification(
    userId: donorUid,
    type: 'donation_success',
    title: 'Donasimu Berhasil',
    body: 'Terima kasih! Donasimu telah terkonfirmasi.',
  );
  ```
- **Campaign Service**: Saat Matthew sudah merilis `CampaignService` final, `HomeFeedService` Bryan dapat diarahkan ke service tersebut sebagai adapter.

## 4. Catatan Paket Gratis (Spark) vs Upgrade Blaze
Sesuai `README.md`, project **`bantukita-mmp2026`** saat ini berjalan pada **Spark Plan**:
- **Image Messaging**: menggunakan kompresi JPEG Base64 (≤ 560.000 karakter) via `FirestorePhotoService` milik project agar berjalan tanpa Firebase Storage Blaze.
- **Push Notifications (FCM)**, **Admin Announcement Fan-out**, dan **Server-side XP / Achievement Ledger (`xp_transactions`, `user_impact_stats`)**: memerlukan Cloud Functions (Blaze). Saat ini:
  - In-app notifications berjalan realtime via Firestore.
  - XP/Level & Achievements dihitung secara deterministik (read-only) dari dokumen `donations` berstatus `paid` — tidak menerima input XP dari client.
  - Achievement **Relawan Terverifikasi** sengaja tetap terkunci sampai ada bukti aktivitas terverifikasi.
