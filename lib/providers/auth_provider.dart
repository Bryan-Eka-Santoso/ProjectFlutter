import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../l10n/app_language.dart';
import '../models/app_user.dart';
import '../services/auth_service.dart';
import '../services/user_service.dart';

enum AuthStatus {
  /// Firebase belum memberi tahu status login (saat app baru dibuka).
  unknown,
  signedOut,

  /// Sudah login tapi email belum diverifikasi.
  unverified,
  signedIn,
}

/// State login dan data akun user yang sedang aktif.
///
/// Pakai di screen: `context.watch<AuthProvider>().user` untuk data akun,
/// `context.read<AuthProvider>().signOut()` untuk aksi.
class AuthProvider extends ChangeNotifier {
  AuthProvider({
    AuthService? authService,
    UserService? userService,
    this.onSettingsLoaded,
  }) : _authService = authService ?? AuthService(),
       _userService = userService ?? UserService() {
    _authSub = _authService.authStateChanges().listen(_onAuthChanged);
  }

  final AuthService _authService;
  final UserService _userService;

  /// Dipanggil setiap pengaturan akun dari Firestore dimuat / berubah.
  final void Function(UserSettings settings)? onSettingsLoaded;
  final Completer<void> _ready = Completer<void>();
  StreamSubscription<User?>? _authSub;
  StreamSubscription<AppUser?>? _userSub;

  AuthStatus _status = AuthStatus.unknown;
  AppUser? _user;

  AuthStatus get status => _status;

  /// Data dari `users/{uid}`; null kalau belum login atau masih dimuat.
  AppUser? get user => _user;

  String? get uid => _authService.currentUser?.uid;

  String get email => _user?.email ?? _authService.currentUser?.email ?? '';

  /// Selesai saat status login pertama kali diketahui.
  Future<void> get ready => _ready.future;

  void _onAuthChanged(User? firebaseUser) {
    _userSub?.cancel();
    _userSub = null;

    if (firebaseUser == null) {
      _status = AuthStatus.signedOut;
      _user = null;
    } else {
      _status = firebaseUser.emailVerified
          ? AuthStatus.signedIn
          : AuthStatus.unverified;
      _userSub = _userService.watchUser(firebaseUser.uid).listen((appUser) {
        _user = appUser;
        if (appUser != null) onSettingsLoaded?.call(appUser.settings);
        notifyListeners();
      }, onError: (Object e) => debugPrint('Gagal memuat data user: $e'));
    }

    if (!_ready.isCompleted) _ready.complete();
    notifyListeners();
  }

  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    UserSettings settings = const UserSettings(),
  }) async {
    final firebaseUser = await _authService.register(
      email: email,
      password: password,
      name: name,
    );
    await _userService.createUser(
      AppUser(
        uid: firebaseUser.uid,
        name: name,
        email: email,
        phone: phone,
        settings: settings,
      ),
    );
  }

  /// Login lalu mengembalikan `true` kalau email sudah diverifikasi.
  Future<bool> signIn({
    required String email,
    required String password,
    UserSettings settings = const UserSettings(),
  }) async {
    final firebaseUser = await _authService.signIn(
      email: email,
      password: password,
    );
    // Akun lama yang dokumennya belum ada (mis. gagal saat daftar).
    final existing = await _userService.getUser(firebaseUser.uid);
    if (existing == null) {
      await _userService.createUser(
        AppUser(
          uid: firebaseUser.uid,
          name: firebaseUser.displayName ?? email.split('@').first,
          email: email,
          settings: settings,
        ),
      );
    }
    return firebaseUser.emailVerified;
  }

  Future<void> resendVerificationEmail() =>
      _authService.sendVerificationEmail();

  /// Cek ulang ke server apakah email sudah diverifikasi.
  Future<bool> checkEmailVerified() async {
    final verified = await _authService.reloadAndCheckVerified();
    if (verified && _status != AuthStatus.signedIn) {
      _status = AuthStatus.signedIn;
      notifyListeners();
    }
    return verified;
  }

  Future<void> sendPasswordReset(String email) =>
      _authService.sendPasswordReset(email);

  Future<void> signOut() => _authService.signOut();

  Future<void> updateProfile({
    required String name,
    required String phone,
    required String nik,
  }) {
    return _userService.updateProfile(
      _requireUid(),
      name: name,
      phone: phone,
      nik: nik,
    );
  }

  Future<void> updatePhoto(String photoBase64) =>
      _userService.updatePhoto(_requireUid(), photoBase64);

  Future<void> setRole(UserRole role) =>
      _userService.updateRole(_requireUid(), role);

  Future<void> updateSettings(UserSettings settings) =>
      _userService.updateSettings(_requireUid(), settings);

  String _requireUid() {
    final id = uid;
    if (id == null)
      throw AuthFailure(
        AppStrings.tr('Kamu belum login.', 'You are not signed in.'),
      );
    return id;
  }

  @override
  void dispose() {
    _authSub?.cancel();
    _userSub?.cancel();
    super.dispose();
  }
}
