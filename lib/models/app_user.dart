import 'package:cloud_firestore/cloud_firestore.dart';

/// Mode akun: donatur biasa atau pengelola panti asuhan.
enum UserRole {
  donor,
  orphanage;

  static UserRole fromString(String? value) =>
      value == 'orphanage' ? UserRole.orphanage : UserRole.donor;
}

/// Pengaturan aplikasi milik user (disimpan di `users/{uid}.settings`).
class UserSettings {
  /// Kode bahasa: 'id' atau 'en'.
  final String language;
  final bool darkMode;
  final bool anonDefault;

  const UserSettings({
    this.language = 'id',
    this.darkMode = false,
    this.anonDefault = false,
  });

  factory UserSettings.fromMap(Map<String, dynamic>? map) {
    if (map == null) return const UserSettings();
    return UserSettings(
      language: map['lang'] as String? ?? 'id',
      darkMode: map['darkMode'] as bool? ?? false,
      anonDefault: map['anonDefault'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toMap() => {
    'lang': language,
    'darkMode': darkMode,
    'anonDefault': anonDefault,
  };

  UserSettings copyWith({String? language, bool? darkMode, bool? anonDefault}) {
    return UserSettings(
      language: language ?? this.language,
      darkMode: darkMode ?? this.darkMode,
      anonDefault: anonDefault ?? this.anonDefault,
    );
  }
}

/// Data akun user dari dokumen `users/{uid}`.
class AppUser {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final String nik;
  final UserRole role;
  final String? orphanageId;

  /// Foto profil kecil (JPEG, base64). Cloud Storage butuh paket Blaze,
  /// jadi foto disimpan langsung di Firestore.
  final String? photoBase64;
  final UserSettings settings;
  final int walletBalance;
  final DateTime? createdAt;

  const AppUser({
    required this.uid,
    required this.name,
    required this.email,
    this.phone = '',
    this.nik = '',
    this.role = UserRole.donor,
    this.orphanageId,
    this.photoBase64,
    this.settings = const UserSettings(),
    this.walletBalance = 0,
    this.createdAt,
  });

  String get firstName {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return 'Kamu';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  bool get isOrphanage => role == UserRole.orphanage;

  factory AppUser.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? const <String, dynamic>{};
    return AppUser(
      uid: doc.id,
      name: data['name'] as String? ?? '',
      email: data['email'] as String? ?? '',
      phone: data['phone'] as String? ?? '',
      nik: data['nik'] as String? ?? '',
      role: UserRole.fromString(data['role'] as String?),
      orphanageId: data['orphanageId'] as String?,
      photoBase64: data['photoBase64'] as String?,
      settings: UserSettings.fromMap(data['settings'] as Map<String, dynamic>?),
      walletBalance: (data['walletBalance'] as num?)?.toInt() ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Data untuk membuat dokumen `users/{uid}` baru.
  Map<String, dynamic> toNewDocMap() => {
    'name': name,
    'email': email,
    'phone': phone,
    'nik': nik,
    'role': role.name,
    'orphanageId': orphanageId,
    'photoBase64': photoBase64,
    'settings': settings.toMap(),
    'walletBalance': 0,
    'createdAt': FieldValue.serverTimestamp(),
  };

  /// Data publik di `profiles/{uid}` (boleh dibaca semua user login).
  Map<String, dynamic> toProfileMap() => {
    'name': name,
    'photoBase64': photoBase64,
    'role': role.name,
    'updatedAt': FieldValue.serverTimestamp(),
  };
}
