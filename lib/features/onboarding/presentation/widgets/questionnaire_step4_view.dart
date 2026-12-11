import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionnaireStep4View extends StatelessWidget {
  final Set<String> selectedGoals;
  final ValueChanged<String> onGoalToggled;

  const QuestionnaireStep4View({
    super.key,
    required this.selectedGoals,
    required this.onGoalToggled,
  });

  @override
  Widget build(BuildContext context) {
    final goals = [
      {
        'id': 'healthy_weight',
        'title': 'Healthy weight',
        'subtitle': 'Gentle, steady progress',
      },
      {
        'id': 'build_strength',
        'title': 'Build strength',
        'subtitle': 'Stronger every day',
      },
      {
        'id': 'move_with_ease',
        'title': 'Move with ease',
        'subtitle': 'Flexibility & balance',
      },
      {
        'id': 'heart_health',
        'title': 'Heart health',
        'subtitle': 'Walking & light cardio',
      },
    ];

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 0),

          // Overline: "Goals"
          Text(
            'Goals',
            style: GoogleFonts.outfit(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),

          // Title: "What would you like to achieve?"
          Text(
            'What would you like to achieve?',
            style: GoogleFonts.barlowCondensed(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0,
              height: 38 / 34,
            ),
          ),
          const SizedBox(height: 6),

          // Subtitle: "Choose as many as you like."
          Text(
            'Choose as many as you like.',
            style: GoogleFonts.outfit(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.75),
            ),
          ),

          const SizedBox(height: 28),

          // 4 Goal Cards
          ...goals.map((item) {
            final isSelected = selectedGoals.contains(item['id']);
            return Padding(
              padding: const EdgeInsets.only(bottom: 14.0),
              child: InkWell(
                onTap: () => onGoalToggled(item['id']!),
                borderRadius: BorderRadius.circular(20.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 22.0,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : const Color(0xFF1A1C1B),
                    borderRadius: BorderRadius.circular(20.0),
                    border: Border.all(
                      color:
                          isSelected ? Colors.white : const Color(0xFF2B2E2C),
                      width: 1.2,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: Colors.white.withValues(alpha: 0.12),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    children: [
                      // Texts
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['title']!,
                              style: GoogleFonts.outfit(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: isSelected
                                    ? const Color(0xFF000000)
                                    : Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item['subtitle']!,
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: isSelected
                                    ? const Color(0xFF6B726E)
                                    : const Color(0xFFF7F7F7),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Circle Selection Indicator
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? const Color(0xFF86B89A) // Sage green fill
                              : Colors.transparent,
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF000000)
                                : Colors.white60,
                            width: isSelected ? 1.5 : 2.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
