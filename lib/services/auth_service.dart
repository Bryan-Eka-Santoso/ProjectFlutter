import 'package:firebase_auth/firebase_auth.dart';
import '../l10n/app_language.dart';

/// Pesan error yang bisa langsung ditampilkan ke user.
class AuthFailure implements Exception {
  final String message;
  const AuthFailure(this.message);

  @override
  String toString() => message;
}

/// Pembungkus Firebase Authentication (email + password).
class AuthService {
  AuthService({FirebaseAuth? auth}) : _auth = auth ?? FirebaseAuth.instance {
    _auth.setLanguageCode(AppStrings.language);
  }

  final FirebaseAuth _auth;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  User? get currentUser => _auth.currentUser;

  Future<User> register({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = cred.user!;
      await user.updateDisplayName(name);
      await user.sendEmailVerification();
      return user;
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_messageFor(e));
    }
  }

  Future<User> signIn({required String email, required String password}) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return cred.user!;
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_messageFor(e));
    }
  }

  Future<void> sendVerificationEmail() async {
    try {
      await _auth.currentUser?.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_messageFor(e));
    }
  }

  /// Memuat ulang data user dari server lalu mengembalikan status verifikasi.
  Future<bool> reloadAndCheckVerified() async {
    final user = _auth.currentUser;
    if (user == null) return false;
    await user.reload();
    return _auth.currentUser?.emailVerified ?? false;
  }

  Future<void> sendPasswordReset(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_messageFor(e));
    }
  }

  Future<void> signOut() => _auth.signOut();

  static String _messageFor(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return AppStrings.tr(
          'Format email tidak valid.',
          'Invalid email format.',
        );
      case 'email-already-in-use':
        return AppStrings.tr(
          'Email ini sudah terdaftar. Silakan masuk.',
          'This email is already registered. Please sign in.',
        );
      case 'weak-password':
        return AppStrings.tr(
          'Password terlalu lemah, minimal 6 karakter.',
          'Password is too weak, use at least 6 characters.',
        );
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return AppStrings.tr(
          'Email atau password salah.',
          'Wrong email or password.',
        );
      case 'user-disabled':
        return AppStrings.tr(
          'Akun ini telah dinonaktifkan.',
          'This account has been disabled.',
        );
      case 'too-many-requests':
        return AppStrings.tr(
          'Terlalu banyak percobaan. Coba lagi beberapa saat lagi.',
          'Too many attempts. Please try again later.',
        );
      case 'network-request-failed':
        return AppStrings.tr(
          'Tidak ada koneksi internet.',
          'No internet connection.',
        );
      case 'operation-not-allowed':
        return AppStrings.tr(
          'Login email/password belum diaktifkan di Firebase.',
          'Email/password sign-in is not enabled in Firebase.',
        );
      default:
        return e.message ??
            AppStrings.tr(
              'Terjadi kesalahan (${e.code}).',
              'Something went wrong (${e.code}).',
            );
    }
  }
}
