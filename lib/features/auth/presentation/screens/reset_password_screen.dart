import '../widgets/auth_visual_frame.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/auth_input_validation.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  int _resendCountdown = 0;
  Timer? _timer;
  String _selectedLanguage = 'EN';

  void _startTimer() {
    _timer?.cancel();
    setState(() => _resendCountdown = 16);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCountdown > 0) {
        setState(() {
          _resendCountdown--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _emailController.dispose();
    super.dispose();
  }

  void _onSendLink() {
    if (_resendCountdown > 0) return;
    if (!validateAuthInput(context, email: _emailController.text)) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Email delivery is unavailable in this preview.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
    _startTimer();
  }

  @override
  Widget build(BuildContext context) => AuthVisualFrame(
        overline: 'Reset password',
        title: 'Having trouble remembering your password?',
        subtitle: 'Enter your email to preview the password reset flow.',
        subtitleGap: 12,
        language: _selectedLanguage,
        onLanguageChanged: (v) => setState(() => _selectedLanguage = v),
        onBack: () => context.canPop() ? context.pop() : context.go('/login'),
        action: 'Send link',
        onAction: _resendCountdown == 0 ? _onSendLink : null,
        content: Padding(
            padding: const EdgeInsets.only(top: 32),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              AuthVisualField(
                  label: 'Email',
                  hint: 'you@email.com',
                  controller: _emailController,
                  keyboard: TextInputType.emailAddress),
              const SizedBox(height: 24),
              GestureDetector(
                  onTap: _resendCountdown == 0 ? _onSendLink : null,
                  child: Text(
                      "Didn't get it? Resend in ${_resendCountdown > 0 ? _resendCountdown : 16}s",
                      style: GoogleFonts.outfit(
                          color: Colors.white, fontSize: 14, height: 24 / 14))),
            ])),
      );
}
