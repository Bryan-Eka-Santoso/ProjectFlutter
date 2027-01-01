import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_language.dart';
import '../../providers/auth_provider.dart';
import '../../providers/settings_provider.dart';
import '../../services/auth_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/validators.dart';

/// Menggantikan MASUK1 & MASUK2.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _isLoading = true);
    final email = _emailController.text.trim();
    try {
      final verified = await context.read<AuthProvider>().signIn(
        email: email,
        password: _passwordController.text,
        settings: context.read<SettingsProvider>().settings,
      );
      if (!mounted) return;
      if (verified) {
        Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
      } else {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/otp',
          (route) => false,
          arguments: email,
        );
      }
    } on AuthFailure catch (e) {
      _showMessage(e.message);
    } catch (e) {
      _showMessage(context.tr('Gagal masuk: $e', 'Sign-in failed: $e'));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _forgotPassword() async {
    final email = _emailController.text.trim();
    final error = Validators.email(email);
    if (error != null) {
      _showMessage(
        context.tr(
          'Isi email yang valid dulu, lalu tekan "Lupa password?".',
          'Enter a valid email first, then tap "Forgot password?".',
        ),
      );
      return;
    }
    try {
      await context.read<AuthProvider>().sendPasswordReset(email);
      _showMessage(
        context.tr(
          'Link reset password dikirim ke $email.',
          'Password reset link sent to $email.',
        ),
      );
    } on AuthFailure catch (e) {
      _showMessage(e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 64, 24, 36),
              decoration: const BoxDecoration(
                gradient: AppTheme.headerGradient,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.volunteer_activism_rounded,
                    size: 52,
                    color: Colors.white,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Bantu Kita',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    context.tr(
                      'Satu Kebaikanmu Mengubah Hari Mereka dengan Bantu Kita',
                      'Your Kindness Changes Their Day with Bantu Kita',
                    ),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr('Masuk', 'Sign In'),
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: context.colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      context.tr(
                        'Masukkan email dan password akun Bantu Kita kamu.',
                        'Enter the email and password of your Bantu Kita account.',
                      ),
                      style: TextStyle(
                        fontSize: 13,
                        color: context.colors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Email',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                      validator: Validators.email,
                      decoration: InputDecoration(
                        hintText: context.tr(
                          'contoh: akunbantukita@gmail.com',
                          'e.g. akunbantukita@gmail.com',
                        ),
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Password',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      onFieldSubmitted: (_) => _submit(),
                      validator: (v) => (v == null || v.isEmpty)
                          ? context.tr(
                              'Password wajib diisi.',
                              'Password is required.',
                            )
                          : null,
                      decoration: InputDecoration(
                        hintText: context.tr(
                          'Masukkan password',
                          'Enter your password',
                        ),
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: ExcludeFocus(
                          // Supaya tombol Next di keyboard tidak berhenti di ikon mata.
                          child: IconButton(
                            onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: _isLoading ? null : _forgotPassword,
                        child: Text(
                          context.tr('Lupa password?', 'Forgot password?'),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: _isLoading ? null : _submit,
                      child: _isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2.5,
                              ),
                            )
                          : Text(context.tr('Masuk', 'Sign In')),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          context.tr(
                            'Belum punya akun? ',
                            "Don't have an account? ",
                          ),
                          style: TextStyle(color: context.colors.textSecondary),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pushReplacementNamed(
                            context,
                            '/register',
                          ),
                          child: Text(
                            context.tr('Daftar', 'Register'),
                            style: TextStyle(
                              color: AppTheme.deepBlue,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(child: Divider()),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            context.tr('atau', 'or'),
                            style: TextStyle(
                              color: context.colors.textSecondary,
                            ),
                          ),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () => _showMessage(
                        context.tr(
                          'Masuk dengan Google belum tersedia.',
                          'Sign in with Google is not available yet.',
                        ),
                      ),
                      icon: const Icon(Icons.g_mobiledata_rounded, size: 26),
                      label: Text(
                        context.tr(
                          'Masuk dengan Google',
                          'Sign in with Google',
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: () => _showMessage(
                        context.tr(
                          'Masuk dengan Facebook belum tersedia.',
                          'Sign in with Facebook is not available yet.',
                        ),
                      ),
                      icon: const Icon(Icons.facebook_rounded, size: 22),
                      label: Text(
                        context.tr(
                          'Masuk dengan Facebook',
                          'Sign in with Facebook',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
