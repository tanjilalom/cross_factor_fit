import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/widgets/sneaker_outline_painter.dart';
import '../widgets/questionnaire_step1_view.dart';
import '../widgets/questionnaire_step2_view.dart';
import '../widgets/questionnaire_step3_view.dart';
import '../widgets/questionnaire_step_equipment_view.dart';
import '../widgets/questionnaire_step4_view.dart';
import '../widgets/questionnaire_step5_view.dart';
import '../widgets/questionnaire_step6_view.dart';

class QuestionnaireScreen extends StatefulWidget {
  const QuestionnaireScreen({super.key});

  @override
  State<QuestionnaireScreen> createState() => _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  static const int _totalSteps = 7;

  // Form State
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController =
      TextEditingController(text: '25');
  String _selectedGender = 'Woman';

  int _heightCm = 165;
  int _weightLb = 137;

  String _selectedActivity = 'just_starting';
  String _selectedEquipment = 'full_gym';

  // Step 4: Goals (Multi-select, default 'healthy_weight' matching screenshot)
  final Set<String> _selectedGoals = {'healthy_weight'};

  // Step 5: Food Habits (Multi-select, default 'less_sugar' matching screenshot)
  final Set<String> _selectedHabits = {'less_sugar'};

  // Step 6: Health Disclaimer Agreement (default true matching screenshot)
  bool _disclaimerAgreed = true;

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _onGoalToggled(String goalId) {
    setState(() {
      if (_selectedGoals.contains(goalId)) {
        if (_selectedGoals.length > 1) {
          _selectedGoals.remove(goalId);
        }
      } else {
        _selectedGoals.add(goalId);
      }
    });
  }

  void _onHabitToggled(String habitId) {
    setState(() {
      if (habitId == 'not_now') {
        _selectedHabits.clear();
        _selectedHabits.add('not_now');
      } else {
        _selectedHabits.remove('not_now');
        if (_selectedHabits.contains(habitId)) {
          _selectedHabits.remove(habitId);
        } else {
          _selectedHabits.add(habitId);
        }
      }
    });
  }

  void _onNext() {
    if (_currentPage < _totalSteps - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Completed questionnaire -> go to Home
      context.go('/home');
    }
  }

  void _onBack() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      if (context.canPop()) {
        context.pop();
      } else {
        context.go('/verify-email');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final canProceed = _currentPage != _totalSteps - 1 || _disclaimerAgreed;

    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        child: Stack(
          children: [
            // Subtle Sneaker Outline in Background
            const SneakerBackgroundGraphic(),

            // Main Content Layout
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: figmaHorizontalInset(context)),
              child: Column(
                children: [
                  const SizedBox(height: 22),

                  // Top Navigation Header:
                  // [Back Button if page > 0] --- [6 Progress Pills] --- [X/6]
                  SizedBox(
                    height: 44,
                    child: Row(
                      children: [
                        // Back Button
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
                          const SizedBox(width: 4),

                        if (_currentPage > 0) const SizedBox(width: 14),

                        // 6 Progress Segments (matching Figma 1/6 .. 6/6)
                        Expanded(
                          child: Row(
                            children: List.generate(6, (index) {
                              final displayStep = _currentPage <= 2
                                  ? _currentPage
                                  : _currentPage - 1;
                              final isCompletedOrActive = index <= displayStep;
                              return Expanded(
                                child: Container(
                                  height: 8,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 2.5),
                                  decoration: BoxDecoration(
                                    color: isCompletedOrActive
                                        ? Colors.white
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(4.0),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 1.2,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Step Counter: "1/6", "2/6", "3/6", "3/6", "4/6", "5/6", "6/6"
                        Text(
                          '${(_currentPage <= 2 ? _currentPage + 1 : _currentPage)}/6',
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // PageView Slides
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      physics: const BouncingScrollPhysics(),
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      children: [
                        // Step 1: About you (Image 3 from prompt 1)
                        QuestionnaireStep1View(
                          nameController: _nameController,
                          ageController: _ageController,
                          selectedGender: _selectedGender,
                          onGenderChanged: (gender) {
                            setState(() {
                              _selectedGender = gender;
                            });
                          },
                        ),

                        // Step 2: Body (Image 4 from prompt 1)
                        QuestionnaireStep2View(
                          heightCm: _heightCm,
                          weightLb: _weightLb,
                          onHeightChanged: (val) {
                            setState(() {
                              _heightCm = val;
                            });
                          },
                          onWeightChanged: (val) {
                            setState(() {
                              _weightLb = val;
                            });
                          },
                        ),

                        // Step 3: Activity level (`2219:13419`)
                        QuestionnaireStep3View(
                          selectedActivity: _selectedActivity,
                          onActivityChanged: (activity) {
                            setState(() {
                              _selectedActivity = activity;
                            });
                          },
                        ),

                        // Step 3b: Training equipment (`2273:1744`)
                        QuestionnaireStepEquipmentView(
                          selectedEquipment: _selectedEquipment,
                          onEquipmentChanged: (eq) {
                            setState(() {
                              _selectedEquipment = eq;
                            });
                          },
                        ),

                        // Step 4: Goals (`2219:13468`)
                        QuestionnaireStep4View(
                          selectedGoals: _selectedGoals,
                          onGoalToggled: _onGoalToggled,
                        ),

                        // Step 5: Nutrition focus (Image 2 from prompt 2)
                        QuestionnaireStep5View(
                          selectedHabits: _selectedHabits,
                          onHabitToggled: _onHabitToggled,
                        ),

                        // Step 6: Health disclaimer (Image 3 from prompt 2)
                        QuestionnaireStep6View(
                          disclaimerAgreed: _disclaimerAgreed,
                          onDisclaimerChanged: (val) {
                            setState(() {
                              _disclaimerAgreed = val;
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  // Bottom Action Button: "Continue" (Image 1, 2, 3 all show "Continue")
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16.0, top: 12.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: canProceed ? _onNext : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          disabledBackgroundColor: Colors.white38,
                          foregroundColor: Colors.black,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                        ),
                        child: Text(
                          'Continue',
                          style: GoogleFonts.outfit(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
