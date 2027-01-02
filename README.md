# Bantu Kita (ProjectFlutter)

Aplikasi mobile **Bantu Kita** berbasis Flutter untuk donasi sosial, pemenuhan kebutuhan panti asuhan terdekat, transparansi penggunaan dana, dan komunikasi relawan/komunitas.

## Fitur Utama (Template UI & Flow)

- **Auth Flow**: Splash Screen, Onboarding (ID/EN), Masuk & Daftar dengan email + password, dan verifikasi email (Firebase Authentication).
- **Beranda**: Dompet Donasi, notifikasi, panti asuhan sekitar, kebutuhan mendesak, dan kampanye pilihan.
- **Donasi & Transparansi**: Filter kategori donasi, detail kampanye, informasi penggunaan dana, riwayat pencairan, laporan kegiatan, riwayat donatur, doa-doa, serta alur pembayaran QRIS.
- **Dampak**: Ringkasan kontribusi donasi, streak kebaikan, dan kalender kebaikan.
- **Pesan & Komunitas**: Chat langsung dengan panti/pengguna dan grup komunitas relawan.
- **Akun & Panti Asuhan**: Edit akun, switch mode Donatur / Panti Asuhan, profil panti, tambah postingan/kebutuhan, serta pengaturan bahasa & tampilan.

## Prerequisites

Pastikan software berikut sudah terpasang di komputer Anda:

- **Flutter SDK**: `3.47.7` (channel `stable`) atau versi kompatibel.
- **Dart SDK**: `^3.9.2` (disertakan bersama Flutter SDK; diuji pada Dart `3.13.5`).
- **Git**: untuk clone dan pengelolaan repository.
- **Android Studio** (dengan Android SDK & Android Emulator) untuk build/run di **Android**.
- **Xcode** & **CocoaPods** (khusus macOS) untuk build/run di **iOS**.
- **JDK 17** untuk build Android (Gradle 8.14.3, AGP 8.11.1, Kotlin 2.4.21). JDK 11 tidak cukup.
- **Node.js 20+ dan JDK 21+** (opsional) untuk menjalankan Firebase Emulator dan tes Security Rules.
- **Firebase CLI** (opsional): `npm install -g firebase-tools`, untuk deploy rules dan menjalankan emulator.

## Cara Menjalankan Project

### 1. Clone Repository

```bash
git clone https://github.com/Bryan-Eka-Santoso/ProjectFlutter.git
```

### 2. Masuk ke Direktori Project

```bash
cd ProjectFlutter
```

### 3. Cek Environment Flutter

```bash
flutter doctor
```

Pastikan tidak ada error pada toolchain Flutter dan platform target (Android/iOS).

### 4. Unduh Dependency

```bash
flutter pub get
```

### 5. Konfigurasi Firebase (wajib)

App ini memakai Firebase project **`bantukita-mmp2026`** (Authentication email/password + Cloud Firestore). Tiga file konfigurasi **tidak ada di git** (sudah di `.gitignore`), jadi minta ke Vincent lewat grup lalu taruh di lokasi ini:

| File | Lokasi |
|---|---|
| `google-services.json` | `android/app/google-services.json` |
| `GoogleService-Info.plist` | `ios/Runner/GoogleService-Info.plist` |
| `firebase_options.dart` | `lib/firebase_options.dart` |

Tanpa ketiga file ini, `flutter run` akan gagal compile (`firebase_options.dart` tidak ditemukan).

Untuk membuka Firebase Console, minta Vincent menambahkan akun Google kamu di **Project settings → Users and permissions**.

Lalu arahkan Flutter ke JDK 17 (cukup sekali per laptop, sesuaikan path-nya):

```bash
flutter config --jdk-dir "C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot"
```

**Catatan paket gratis (Spark):** Cloud Storage dan Cloud Functions tidak tersedia. Foto disimpan di Firestore sebagai base64 yang sudah dikecilkan (lihat `UserService.updatePhoto`), dan semua logika dijalankan dari app. Karena itu Security Rules dibuat ketat (lihat bagian *Firestore Security Rules* di bawah).

### 6. Cek Device yang Tersedia

```bash
flutter devices
```

Pastikan emulator Android, simulator iOS, atau perangkat fisik sudah terdeteksi.

### 7. Jalankan Aplikasi

```bash
flutter run
```

Kalau belum ada device, nyalakan emulator dulu, misalnya `flutter emulators --launch Pixel_7`.

#### Opsional: pakai Firebase Emulator (data tes tidak masuk ke database asli)

```bash
# Terminal 1 (butuh JDK 21+ di PATH)
firebase emulators:start --project bantukita-mmp2026

# Terminal 2
flutter run --dart-define=USE_FIREBASE_EMULATOR=true
```

Emulator Android otomatis terhubung ke laptop lewat `10.0.2.2`. Untuk HP asli, tambahkan `--dart-define=FIREBASE_EMULATOR_HOST=<IP laptop>`. Firebase Emulator UI bisa dibuka di http://localhost:4000.

## Panduan Kode untuk Anggota Tim

- **State management:** Provider. Data akun ada di `AuthProvider` (`context.watch<AuthProvider>().user`), pengaturan ada di `SettingsProvider`.
- **Warna:** pakai `context.colors.textPrimary`, `textSecondary`, `surface`, `background`, `border`, `softBlue` supaya ikut mode gelap. Warna brand (`AppTheme.deepBlue`, `primaryBlue`, `success`, `warning`) tetap pakai `AppTheme`. Konstanta lama `AppTheme.textPrimary` dkk. sudah ditandai *deprecated*.
- **Bahasa:** bungkus teks UI dengan `context.tr('Teks Indonesia', 'English text')` (import `lib/l10n/app_language.dart`). Di luar widget (service, validator) pakai `AppStrings.tr(...)`.
- **Validasi form:** pakai `lib/utils/validators.dart`.

## Firestore Security Rules

Aturan ada di `firestore.rules` dan mengikuti kontrak data di dokumen pembagian tugas. Yang penting untuk diketahui:

- **Saldo dompet** (`users.walletBalance`) hanya bisa berubah dalam satu batch bersama dokumen baru di `wallet_transactions`, dengan `lastWalletTxId` diisi id transaksi tersebut dan nominal yang sama.
- **Dana terkumpul** (`campaigns.collected`/`donorCount`, `needs.collectedQty`) hanya bisa bertambah dalam satu batch yang juga mengubah donasi dari `pending` ke `paid`, dengan `lastDonationId` diisi id donasi tersebut.
- `orphanages.verified` hanya bisa diubah dari Firebase Console.
- **Penyelenggara kampanye** (`campaigns.organizerId`) boleh berisi uid user sendiri atau id panti milik user. Keduanya bisa mencatat pencairan dan laporan kegiatan.
- **Pencairan dana** wajib punya foto bukti (`receiptBase64`) dan `date` yang tidak di masa depan.
- **Foto base64** (`photoBase64`, `receiptBase64`) maksimal 560.000 karakter supaya dokumen tetap di bawah 1 MiB.
- **Mode DEMO transparansi** (`gilbert_transparency_demos/{uid}`) hanya untuk akun Panti, hanya bisa dibaca pemiliknya, dan angkanya tetap (Rp500.000, 10 donatur).
- Koleksi yang belum terdaftar di `firestore.rules` otomatis ditolak.

Contoh batch bayar donasi pakai dompet ada di `firestore-tests/rules.test.js` (tes *"bayar pakai dompet"*).

### Tes Security Rules

Setiap kali mengubah `firestore.rules`, jalankan tesnya dulu (butuh Node.js dan JDK 21+):

```bash
cd firestore-tests
npm install
npm test
```

Kalau semua lolos, deploy:

```bash
firebase deploy --only firestore:rules --project bantukita-mmp2026
```

## Build Aplikasi

Platform yang saat ini tersedia di repository ini adalah **Android** (`android/`) dan **iOS** (`ios/`).

### Android

```bash
# Build APK (release)
flutter build apk --release

# Build Android App Bundle (untuk Play Store)
flutter build appbundle --release
```

### iOS (khusus macOS)

```bash
flutter build ios --release
```

## Troubleshooting Setelah `git clone`

1. **Error `android/local.properties` tidak ditemukan atau SDK path salah**
   Jalankan `flutter pub get` atau `flutter run` — Flutter akan otomatis membuat ulang `android/local.properties` sesuai path SDK di komputer Anda.
2. **Error dependency atau cache bermasalah**
   Bersihkan cache dan unduh ulang dependency:
   ```bash
   flutter clean
   flutter pub get
   ```
3. **Gradle build gagal di Android karena versi Java**
   Gradle 8.14.3 dan AGP 8.11.1 butuh **JDK 17**. Jalankan `flutter config --jdk-dir "<path JDK 17>"`, lalu cek dengan `flutter doctor -v`. Jangan turunkan versi Gradle/AGP/Kotlin: Flutter versi ini menolak versi yang lebih lama.
4. **`firebase_options.dart` / `google-services.json` tidak ditemukan**
   Tiga file konfigurasi Firebase belum dipasang. Lihat langkah 5.
5. **`PERMISSION_DENIED` dari Firestore**
   Request ditolak `firestore.rules`. Cek nama koleksi/field sesuai kontrak data, dan pastikan user sudah login serta emailnya sudah terverifikasi kalau layar itu butuh login.
6. **Device tidak terdeteksi saat `flutter run`**
   - Aktifkan **USB Debugging** di perangkat Android, atau jalankan Android Emulator terlebih dahulu dari Android Studio.
   - Verifikasi kembali dengan `flutter devices`.
7. **Analisis kode (linting)**
   Untuk memastikan tidak ada error analisis:
   ```bash
   flutter analyze
   ```
