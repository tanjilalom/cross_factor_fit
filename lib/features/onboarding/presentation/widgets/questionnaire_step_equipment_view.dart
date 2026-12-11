import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionnaireStepEquipmentView extends StatelessWidget {
  final String selectedEquipment;
  final ValueChanged<String> onEquipmentChanged;

  const QuestionnaireStepEquipmentView({
    super.key,
    required this.selectedEquipment,
    required this.onEquipmentChanged,
  });

  static const List<Map<String, String>> _options = [
    {
      'id': 'full_gym',
      'title': 'Full gym',
      'subtitle': 'Can be consistent',
    },
    {
      'id': 'homemade',
      'title': "Homemade equipment's",
      'subtitle': 'Good but need hard work',
    },
    {
      'id': 'body_weight',
      'title': 'Body weight',
      'subtitle': 'A lengthy process but effective',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 0),

          // Overline: "Training equipment's"
          Text(
            "Training equipment's",
            style: GoogleFonts.outfit(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),

          // Title: "How you want to do your trainuing"
          Text(
            'How you want to do your\ntrainuing',
            style: GoogleFonts.barlowCondensed(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0,
              height: 38 / 34,
            ),
          ),

          const SizedBox(height: 28),

          // 3 Selectable Cards
          ..._options.map((option) {
            final isSelected = selectedEquipment == option['id'];
            return Padding(
              padding: const EdgeInsets.only(bottom: 14.0),
              child: InkWell(
                onTap: () => onEquipmentChanged(option['id']!),
                borderRadius: BorderRadius.circular(8.0),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 22.0,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.white
                        : const Color(0xFF1E201F).withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(
                      color:
                          isSelected ? Colors.white : const Color(0xFF3A3D3B),
                      width: 1.3,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              option['title']!,
                              style: GoogleFonts.outfit(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: isSelected ? Colors.black : Colors.white,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              option['subtitle']!,
                              style: GoogleFonts.outfit(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: isSelected
                                    ? const Color(0xFF6B706E)
                                    : Colors.white.withValues(alpha: 0.85),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? const Color(0xFF7BA888)
                              : Colors.transparent,
                          border: Border.all(
                            color: isSelected ? Colors.black : Colors.white,
                            width: 2.0,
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
