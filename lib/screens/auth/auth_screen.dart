import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../providers/user_provider.dart';
import '../../widgets/auth_text_field.dart';
import '../../widgets/subtitle_text.dart';
import '../../widgets/title_text.dart';

class AuthScreen extends StatefulWidget {
  static const routeName = '/AuthScreen';
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _isLogin = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _isLoading = true);

    final provider = context.read<UserProvider>();
    final error = _isLogin
        ? await provider.login(
            _emailController.text,
            _passwordController.text,
          )
        : await provider.register(
            _nameController.text,
            _emailController.text,
            _passwordController.text,
          );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (error != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isLogin ? 'Prijava' : 'Registracija')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: const BoxDecoration(
                      color: AppColors.mintLight,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.pets,
                      size: 40,
                      color: AppColors.mintDark,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TitlesTextWidget(
                    label: _isLogin ? 'Dobrodošli nazad' : 'Napravite nalog',
                    fontSize: 22,
                  ),
                  const SizedBox(height: 20),
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(value: true, label: Text('Prijava')),
                      ButtonSegment(value: false, label: Text('Registracija')),
                    ],
                    selected: {_isLogin},
                    onSelectionChanged: (value) {
                      _formKey.currentState?.reset();
                      setState(() => _isLogin = value.first);
                    },
                  ),
                  const SizedBox(height: 20),
                  if (!_isLogin) ...[
                    AuthTextField(
                      controller: _nameController,
                      label: 'Ime i prezime',
                      icon: Icons.person_outline,
                      validator: (v) => (v == null || v.trim().length < 2)
                          ? 'Unesite ime'
                          : null,
                    ),
                    const SizedBox(height: 14),
                  ],
                  AuthTextField(
                    controller: _emailController,
                    label: 'Email',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      final value = v?.trim() ?? '';
                      if (!RegExp(r'^\S+@\S+\.\S+$').hasMatch(value)) {
                        return 'Unesite ispravan email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  AuthTextField(
                    controller: _passwordController,
                    label: 'Lozinka',
                    icon: Icons.lock_outline,
                    isPassword: true,
                    validator: (v) {
                      final value = v ?? '';
                      if (value.isEmpty) return 'Unesite lozinku';
                      if (!_isLogin && !UserProvider.passwordRule.hasMatch(value)) {
                        return 'Najmanje 8 karaktera, malo slovo, veliko slovo i broj';
                      }
                      return null;
                    },
                  ),
                  if (!_isLogin) ...[
                    const SizedBox(height: 14),
                    AuthTextField(
                      controller: _confirmController,
                      label: 'Potvrdite lozinku',
                      icon: Icons.lock_outline,
                      isPassword: true,
                      validator: (v) => v != _passwordController.text
                          ? 'Lozinke se ne poklapaju'
                          : null,
                    ),
                  ],
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _submit,
                      child: _isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(_isLogin ? 'Prijavi se' : 'Registruj se'),
                    ),
                  ),
                  if (_isLogin) ...[
                    const SizedBox(height: 18),
                    const SubtitleTextWidget(
                      label: 'Test admin: admin@petshop.rs / Admin12345',
                      fontSize: 12,
                      color: AppColors.textMuted,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}