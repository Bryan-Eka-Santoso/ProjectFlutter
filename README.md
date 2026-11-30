# Bantu Kita (ProjectFlutter)

Aplikasi mobile **Bantu Kita** berbasis Flutter untuk donasi sosial, pemenuhan kebutuhan panti asuhan terdekat, transparansi penggunaan dana, dan komunikasi relawan/komunitas.

## Fitur Utama (Template UI & Flow)

- **Auth Flow**: Splash Screen, Onboarding (ID/EN), Masuk, Daftar, dan Verifikasi OTP.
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
- **Java / JDK 11** (sesuai konfigurasi `android/app/build.gradle.kts`).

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

### 5. Konfigurasi Tambahan (Environment, Backend, Code Generation)

- **Environment Variable (`.env`)**: Saat ini project **belum memerlukan** file `.env`.
- **Firebase / Backend / API**: Saat ini aplikasi masih menggunakan data dummy lokal di `lib/data/dummy_data.dart` dan belum terhubung ke Firebase atau backend eksternal.
- **Code Generation**: Project tidak menggunakan `build_runner`, `freezed`, atau code generator tambahan, sehingga tidak ada langkah code generation yang perlu dijalankan.

### 6. Cek Device yang Tersedia

```bash
flutter devices
```

Pastikan emulator Android, simulator iOS, atau perangkat fisik sudah terdeteksi.

### 7. Jalankan Aplikasi

```bash
flutter run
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
   Project ini dikonfigurasi menggunakan **Java 11** (`JavaVersion.VERSION_11`). Pastikan Android Studio / `JAVA_HOME` menggunakan JDK yang kompatibel.
4. **Device tidak terdeteksi saat `flutter run`**
   - Aktifkan **USB Debugging** di perangkat Android, atau jalankan Android Emulator terlebih dahulu dari Android Studio.
   - Verifikasi kembali dengan `flutter devices`.
5. **Analisis kode (linting)**
   Untuk memastikan tidak ada error analisis:
   ```bash
   flutter analyze
   ```
