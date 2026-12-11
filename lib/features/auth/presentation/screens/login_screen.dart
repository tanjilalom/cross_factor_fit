import '../widgets/auth_visual_frame.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/auth_input_validation.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String _selectedLanguage = 'EN';

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (!validateAuthInput(context,
        email: _emailController.text, password: _passwordController.text)) {
      return;
    }
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) => AuthVisualFrame(
        overline: 'Welcome back',
        title: 'Hey! Ready to pick up where you left off?',
        subtitle: 'Log in to continue your plan.',
        language: _selectedLanguage,
        onLanguageChanged: (v) => setState(() => _selectedLanguage = v),
        onBack: () => context.canPop() ? context.pop() : context.go('/splash'),
        action: 'Log in',
        onAction: _onLogin,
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
              const SizedBox(height: 24),
              Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () => context.push('/reset-password'),
                    child: Text('Forgot password',
                        style: GoogleFonts.outfit(
                            color: const Color(0xFFD4756F),
                            fontSize: 16,
                            height: 1.5)),
                  )),
            ])),
      );
}
