import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/widgets/app_top_header.dart';
import '../../../../core/widgets/sneaker_outline_painter.dart';

/// Matches Figma frame `2219:19559` ("Let AI build your plan") 1:1
class AiCoachSetupScreen extends StatefulWidget {
  const AiCoachSetupScreen({super.key});

  @override
  State<AiCoachSetupScreen> createState() => _AiCoachSetupScreenState();
}

class _AiCoachSetupScreenState extends State<AiCoachSetupScreen> {
  String _selectedGoal = 'Lose weight';
  final Set<String> _selectedAllergies = {};
  final Set<String> _selectedMedical = {};

  static const List<String> _goals = [
    'Lose weight',
    'Maintain',
    'Build muscle',
  ];

  static const List<String> _allergies = [
    'Nuts',
    'Dairy',
    'Gluten',
    'Eggs',
    'Soy',
    'Shellfish',
    'Fish',
  ];

  static const List<String> _medicalIssues = [
    'Knee pain',
    'Back pain',
    'Heart condition',
    'High blood pressure',
    'Shoulder injury',
    'Asthma',
    'Diabetes',
    'Pregnancy',
  ];

  void _toggleItem(Set<String> set, String item) {
    setState(() {
      if (set.contains(item)) {
        set.remove(item);
      } else {
        set.add(item);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        child: Stack(
          children: [
            const SneakerBackgroundGraphic(),
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
                  figmaHorizontalInset(context), 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppTopHeader(
                    dateText: 'Tuesday, June 10',
                    title: 'Let AI build your plan',
                    bellBeforePro: true,
                  ),
                  const SizedBox(height: 28),
                  Text(
                    'Tell the coach your goal and health details. Every workout, challenge and calorie target is set automatically from this.',
                    style: GoogleFonts.outfit(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 14,
                      height: 20 / 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Main Form Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF222222),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFF383838),
                        width: 1.0,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Goal
                        Text(
                          'Goal',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 14,
                            height: 20 / 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: _goals.map((goal) {
                            final isSelected = _selectedGoal == goal;
                            return InkWell(
                              onTap: () => setState(() => _selectedGoal = goal),
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Colors.white
                                      : const Color(0xFF000000),
                                  borderRadius: BorderRadius.circular(
                                    isSelected ? 100 : 8,
                                  ),
                                  border: Border.all(
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF383838),
                                  ),
                                ),
                                child: Text(
                                  goal,
                                  style: GoogleFonts.outfit(
                                    color: isSelected
                                        ? Colors.black
                                        : Colors.white,
                                    fontSize: 12,
                                    height: 18 / 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16),

                        // Resting calories (BMR)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                                child: Text(
                              'Resting calories (BMR)',
                              style: GoogleFonts.outfit(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 14,
                                height: 20 / 14,
                                fontWeight: FontWeight.w500,
                              ),
                            )),
                            Text(
                              '1600 kcal',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 14,
                                height: 20 / 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Allergies
                        Text(
                          'Allergies',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 14,
                            height: 20 / 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: _allergies.map((item) {
                            final isSelected =
                                _selectedAllergies.contains(item);
                            return _buildChip(
                              label: item,
                              isSelected: isSelected,
                              onTap: () =>
                                  _toggleItem(_selectedAllergies, item),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16),

                        // Medical issues
                        Text(
                          'Medical issues',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 14,
                            height: 20 / 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: _medicalIssues.map((item) {
                            final isSelected = _selectedMedical.contains(item);
                            return _buildChip(
                              label: item,
                              isSelected: isSelected,
                              onTap: () => _toggleItem(_selectedMedical, item),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),

                        // Save profile button
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: () {
                              if (context.canPop()) {
                                context.pop();
                              } else {
                                context.go('/train');
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              'Save profile',
                              style: GoogleFonts.outfit(
                                color: Colors.black,
                                fontSize: 14,
                                height: 20 / 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Skip, use defaults
                  Center(
                    child: TextButton(
                      onPressed: () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go('/train');
                        }
                      },
                      child: Text(
                        'Skip, use defaults',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 14,
                          height: 20 / 14,
                          fontWeight: FontWeight.w400,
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

  Widget _buildChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : const Color(0xFF000000),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.white : const Color(0xFF383838),
            width: 1.0,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            color: isSelected ? Colors.black : Colors.white,
            fontSize: 12,
            height: 18 / 12,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
