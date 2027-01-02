import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_language.dart';
import '../../providers/auth_provider.dart';
import '../../providers/settings_provider.dart';
import '../../services/auth_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/validators.dart';

/// Menggantikan DAFTAR1, DAFTAR2, dan DAFTAR3.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _isLoading = true);
    final email = _emailController.text.trim();
    try {
      await context.read<AuthProvider>().register(
        name: _nameController.text.trim(),
        email: email,
        phone: _phoneController.text.replaceAll(RegExp(r'[\s-]'), ''),
        password: _passwordController.text,
        settings: context.read<SettingsProvider>().settings,
      );
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/otp',
        (route) => false,
        arguments: email,
      );
    } on AuthFailure catch (e) {
      _showMessage(e.message);
    } catch (e) {
      _showMessage(
        context.tr('Gagal mendaftar: $e', 'Registration failed: $e'),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
    ),
  );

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
                    context.tr(
                      'Daftar Akun Bantu Kita',
                      'Create a Bantu Kita Account',
                    ),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    context.tr(
                      'Dari Tanganmu Tumbuh Senyum Mereka dengan Bantu Kita',
                      'From Your Hands Grow Their Smiles with Bantu Kita',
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
                    _label(context.tr('Nama Lengkap', 'Full Name')),
                    TextFormField(
                      controller: _nameController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.name],
                      validator: (v) => Validators.required(
                        v,
                        context.tr('Nama lengkap', 'Full name'),
                      ),
                      decoration: InputDecoration(
                        hintText: context.tr(
                          'Masukkan nama lengkap',
                          'Enter your full name',
                        ),
                        prefixIcon: Icon(Icons.badge_outlined),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _label('Email'),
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
                    _label(context.tr('Nomor Ponsel', 'Phone Number')),
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.telephoneNumber],
                      validator: Validators.phone,
                      decoration: const InputDecoration(
                        hintText: '081234512345',
                        prefixIcon: Icon(Icons.phone_android_rounded),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _label('Password'),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.newPassword],
                      validator: Validators.password,
                      decoration: InputDecoration(
                        hintText: context.tr(
                          'Minimal 6 karakter',
                          'At least 6 characters',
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
                    const SizedBox(height: 16),
                    _label(
                      context.tr('Konfirmasi Password', 'Confirm Password'),
                    ),
                    TextFormField(
                      controller: _confirmController,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _submit(),
                      validator: (v) => v != _passwordController.text
                          ? context.tr(
                              'Password tidak sama.',
                              'Passwords do not match.',
                            )
                          : null,
                      decoration: InputDecoration(
                        hintText: context.tr(
                          'Ulangi password',
                          'Re-enter password',
                        ),
                        prefixIcon: Icon(Icons.lock_outline_rounded),
                      ),
                    ),
                    const SizedBox(height: 24),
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
                          : Text(context.tr('Daftar', 'Register')),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          context.tr(
                            'Sudah punya akun? ',
                            'Already have an account? ',
                          ),
                          style: TextStyle(color: context.colors.textSecondary),
                        ),
                        GestureDetector(
                          onTap: () =>
                              Navigator.pushReplacementNamed(context, '/login'),
                          child: Text(
                            context.tr('Masuk', 'Sign In'),
                            style: TextStyle(
                              color: AppTheme.deepBlue,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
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
