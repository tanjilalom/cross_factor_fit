import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import '../../../../core/widgets/batch_one_safe_area.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/onboarding_step1_view.dart';
import '../widgets/onboarding_step2_view.dart';
import '../widgets/onboarding_step3_view.dart';
import '../widgets/onboarding_step4_view.dart';
import '../widgets/onboarding_step_scanned_view.dart';
import '../widgets/onboarding_step5_view.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  static const int _totalSteps = 6;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentPage < _totalSteps - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeInOut,
      );
    } else {
      // Completed onboarding showcase -> Move to Sign up
      context.push('/signup');
    }
  }

  void _onBack() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeInOut,
      );
    } else {
      if (context.canPop()) {
        context.pop();
      } else {
        context.go('/splash');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BatchOneSafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 0),

              // Top Navigation Header: [Back Button] -- [6 Progress Dots] -- [Skip]
              SizedBox(
                height: 44,
                child: Row(
                  children: [
                    // Back Button (shown on steps > 0)
                    if (_currentPage > 0)
                      InkWell(
                        onTap: _onBack,
                        borderRadius: BorderRadius.circular(24.0),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: const BoxDecoration(
                            color: Color(0xFFD9D9D9),
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const AppIcon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 17,
                            color: Color(0xFF000000),
                          ),
                        ),
                      )
                    else
                      const SizedBox(width: 44),

                    // 6 Progress Dots Indicator (matching Figma 2219:13953 -> 2219:13825)
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_totalSteps, (index) {
                          final isActive = index == _currentPage;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.symmetric(horizontal: 3.5),
                            width: isActive ? 28.0 : 10.0,
                            height: 6.0,
                            decoration: BoxDecoration(
                              color: isActive
                                  ? const Color(0xFF75AC86)
                                  : const Color(0xFFD9D9D9),
                              borderRadius: BorderRadius.circular(3.0),
                            ),
                          );
                        }),
                      ),
                    ),

                    // Skip Button (Top-Right)
                    TextButton(
                      onPressed: () {
                        context.push('/signup');
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      child: Text(
                        'Skip',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // PageView Slides (6 exact Figma slides)
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  children: const [
                    OnboardingStep1View(),
                    OnboardingStep2View(),
                    OnboardingStep3View(),
                    OnboardingStep4View(),
                    OnboardingStepScannedView(),
                    OnboardingStep5View(),
                  ],
                ),
              ),

              // Bottom Action Button: "Continue"
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 1.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _onNext,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(0, 52),
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    child: Text(
                      'Continue',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
