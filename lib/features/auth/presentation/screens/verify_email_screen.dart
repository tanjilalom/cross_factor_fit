import '../widgets/auth_visual_frame.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class VerifyEmailScreen extends StatefulWidget {
  final String email;

  const VerifyEmailScreen({
    super.key,
    this.email = 'yoy@gmail.com',
  });

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  static const int _otpLength = 6;
  final List<TextEditingController> _controllers =
      List.generate(_otpLength, (_) => TextEditingController());
  final List<FocusNode> _focusNodes =
      List.generate(_otpLength, (_) => FocusNode());

  int _resendCountdown = 16;
  Timer? _timer;
  String _selectedLanguage = 'EN';

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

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
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  String get _currentOtp => _controllers.map((c) => c.text).join();

  void _onCreateAccount() {
    if (!RegExp(r'^\d{6}$').hasMatch(_currentOtp)) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Enter all six digits.')),
        );
      return;
    }
    // UI prototype: server verification must be added before production use.
    context.push('/questionnaire');
  }

  @override
  Widget build(BuildContext context) => AuthVisualFrame(
        overline: 'Verify your email',
        title: 'Enter verification code',
        subtitle:
            'Use any six digits to preview verification for ${widget.email}.',
        subtitleGap: 12,
        language: _selectedLanguage,
        onLanguageChanged: (v) => setState(() => _selectedLanguage = v),
        onBack: () => context.canPop() ? context.pop() : context.go('/signup'),
        action: 'Create account',
        onAction: _onCreateAccount,
        content: Padding(
            padding: const EdgeInsets.only(top: 32),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(
                  children: List.generate(
                      _otpLength,
                      (i) => Expanded(
                              child: Padding(
                            padding: EdgeInsets.only(
                                right: i == _otpLength - 1 ? 0 : 8),
                            child: SizedBox(
                                height: 48,
                                child: TextField(
                                  controller: _controllers[i],
                                  focusNode: _focusNodes[i],
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  textAlign: TextAlign.center,
                                  maxLength: 1,
                                  style: GoogleFonts.outfit(
                                      color: Colors.black,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500),
                                  cursorColor: Colors.black,
                                  decoration: InputDecoration(
                                    counterText: '',
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: EdgeInsets.zero,
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: BorderSide.none),
                                  ),
                                  onChanged: (v) {
                                    if (v.isNotEmpty && i < _otpLength - 1) {
                                      _focusNodes[i + 1].requestFocus();
                                    }
                                    if (v.isEmpty && i > 0) {
                                      _focusNodes[i - 1].requestFocus();
                                    }
                                    if (v.isNotEmpty && i == _otpLength - 1) {
                                      _focusNodes[i].unfocus();
                                    }
                                    setState(() {});
                                  },
                                )),
                          )))),
              const SizedBox(height: 24),
              GestureDetector(
                  onTap: _resendCountdown == 0 ? _startTimer : null,
                  child: Text(
                      _resendCountdown > 0
                          ? "Didn't get it? Resend in ${_resendCountdown}s"
                          : "Didn't get it? Resend code",
                      style: GoogleFonts.outfit(
                          color: Colors.white, fontSize: 14, height: 24 / 14))),
              const SizedBox(height: 8),
              GestureDetector(
                  onTap: () =>
                      context.canPop() ? context.pop() : context.go('/signup'),
                  child: Text('Change email',
                      style: GoogleFonts.outfit(
                          color: Colors.white, fontSize: 16, height: 1.5))),
            ])),
      );
}
