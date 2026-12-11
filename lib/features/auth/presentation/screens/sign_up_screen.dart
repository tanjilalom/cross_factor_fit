import '../widgets/auth_visual_frame.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/auth_input_validation.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String _selectedLanguage = 'EN';

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onVerifyNow() {
    final email = _emailController.text.trim();
    if (!validateAuthInput(context,
        email: email, password: _passwordController.text)) {
      return;
    }

    context.push(
      '/verify-email',
      extra: email,
    );
  }

  @override
  Widget build(BuildContext context) => AuthVisualFrame(
        overline: 'Sign up',
        title: "Let's make it official",
        subtitle: 'Taking a daily promise.',
        language: _selectedLanguage,
        onLanguageChanged: (v) => setState(() => _selectedLanguage = v),
        onBack: () =>
            context.canPop() ? context.pop() : context.go('/onboarding'),
        action: 'Verify now',
        onAction: _onVerifyNow,
        content: Padding(
            padding: const EdgeInsets.only(top: 24),
            child: Column(children: [
              AuthVisualField(
                  label: 'Email',
                  hint: 'you@email.com',
                  controller: _emailController,
                  keyboard: TextInputType.emailAddress),
              const SizedBox(height: 16),
              AuthVisualField(
                  label: 'Password',
                  hint: '8+ characters',
                  controller: _passwordController,
                  obscure: true),
              const AuthStrengthBars(),
            ])),
      );
}
