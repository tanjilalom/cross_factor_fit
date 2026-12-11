import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/widgets/app_safe_area.dart';
import '../../../../core/widgets/cross_factor_logo.dart';
import '../../../../core/widgets/language_selector_pill.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String _selectedLanguage = 'EN';
  @override
  Widget build(BuildContext context) => Scaffold(
      backgroundColor: Colors.black,
      body: Stack(children: [
        const Center(child: CrossFactorLogo(scale: 245 / 270)),
        AppSafeArea(
            child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: figmaHorizontalInset(context)),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 22),
                      LanguageSelectorPill(
                          currentLanguage: _selectedLanguage,
                          onLanguageChanged: (value) =>
                              setState(() => _selectedLanguage = value)),
                      const Spacer(),
                      SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                              onPressed: () => context.push('/onboarding'),
                              style: ElevatedButton.styleFrom(
                                  minimumSize: const Size(0, 52),
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                  textStyle: GoogleFonts.outfit(
                                      fontSize: 16,
                                      height: 1.5,
                                      fontWeight: FontWeight.w500)),
                              child: const Text("Let's move"))),
                      const SizedBox(height: 12),
                      SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: OutlinedButton(
                              onPressed: () => context.push('/login'),
                              style: OutlinedButton.styleFrom(
                                  minimumSize: const Size(0, 52),
                                  backgroundColor:
                                      Colors.white.withValues(alpha: .1),
                                  foregroundColor: const Color(0xFFD9D9D9),
                                  side: const BorderSide(
                                      color: Color(0x40F7F7F7)),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                  textStyle: GoogleFonts.outfit(
                                      fontSize: 16,
                                      height: 1.5,
                                      fontWeight: FontWeight.w500)),
                              child: const Text('Already a user'))),
                    ]))),
      ]));
}
