import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionnaireStep3View extends StatelessWidget {
  final String selectedActivity;
  final ValueChanged<String> onActivityChanged;

  const QuestionnaireStep3View({
    super.key,
    required this.selectedActivity,
    required this.onActivityChanged,
  });

  @override
  Widget build(BuildContext context) {
    final activities = [
      {
        'id': 'just_starting',
        'title': 'Just starting',
        'subtitle': 'I rarely exercise right now',
        'icon': Icons.weekend_rounded, // Relaxing / starting out
        'accent': const Color(0xFFDCA456),
      },
      {
        'id': 'somewhat_active',
        'title': 'Somewhat active',
        'subtitle': 'I walk or exercise 1–3 times a week',
        'icon': Icons.directions_bike_rounded, // Cycling / walking
        'accent': const Color(0xFF6B8DB3),
      },
      {
        'id': 'very_active',
        'title': 'Very active',
        'subtitle': 'I exercise 4 or more times a week',
        'icon': Icons.fitness_center_rounded, // Intense workout / training
        'accent': const Color(0xFF86B89A),
      },
    ];

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 0),

          // Overline: "Activity level"
          Text(
            'Activity level',
            style: GoogleFonts.outfit(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),

          // Title: "How active are you"
          Text(
            'How active are you',
            style: GoogleFonts.barlowCondensed(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0,
              height: 38 / 34,
            ),
          ),

          const SizedBox(height: 24),

          // 3 Activity Cards
          ...activities.map((item) {
            final isSelected = selectedActivity == item['id'];
            return Padding(
              padding: const EdgeInsets.only(bottom: 14.0),
              child: InkWell(
                onTap: () => onActivityChanged(item['id'] as String),
                borderRadius: BorderRadius.circular(20.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18.0,
                    vertical: 20.0,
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
                              color: Colors.white.withValues(alpha: 0.15),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    children: [
                      // Illustration / Icon Badge
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (item['accent'] as Color)
                                  .withValues(alpha: 0.18)
                              : const Color(0xFF262927),
                          borderRadius: BorderRadius.circular(14.0),
                        ),
                        alignment: Alignment.center,
                        child: AppIcon(
                          item['icon'] as IconData,
                          size: 24,
                          color: isSelected
                              ? const Color(0xFF000000)
                              : Colors.white70,
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Text Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['title'] as String,
                              style: GoogleFonts.outfit(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: isSelected
                                    ? const Color(0xFF000000)
                                    : Colors.white,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              item['subtitle'] as String,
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

                      // Custom Radio Indicator (matching Image 5)
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? const Color(0xFF86B89A) // Sage Green fill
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
