import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionnaireStep6View extends StatelessWidget {
  final bool disclaimerAgreed;
  final ValueChanged<bool> onDisclaimerChanged;

  const QuestionnaireStep6View({
    super.key,
    required this.disclaimerAgreed,
    required this.onDisclaimerChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 0),

          // Overline: "Health disclaimer"
          Text(
            'Health disclaimer',
            style: GoogleFonts.outfit(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),

          // Title: "Your safety comes first"
          Text(
            'Your safety comes first',
            style: GoogleFonts.barlowCondensed(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0,
              height: 38 / 34,
            ),
          ),

          const SizedBox(height: 28),

          // Light Grey Disclaimer Card (matching Image 3)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22.0),
            decoration: BoxDecoration(
              color: const Color(0xFFD9D9D9), // Silver/light grey surface
              borderRadius: BorderRadius.circular(26.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Paragraph 1
                Text(
                  "We gives general fitness guidance it isn't medical advice.",
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    height: 1.45,
                    color: const Color(0xFF000000),
                  ),
                ),
                const SizedBox(height: 16),

                // Paragraph 2
                Text(
                  "Check with a doctor before starting if you're pregnant, recovering from injury, or have a heart, lung or joint condition.",
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    height: 1.45,
                    color: const Color(0xFF000000),
                  ),
                ),
                const SizedBox(height: 16),

                // Paragraph 3
                Text(
                  'Feel dizzy, faint, or pain in your chest? Stop right away and seek help.',
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    height: 1.45,
                    color: const Color(0xFF000000),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // Agreement Checkbox: [✓] "I have read and understood this."
          InkWell(
            onTap: () => onDisclaimerChanged(!disclaimerAgreed),
            borderRadius: BorderRadius.circular(8.0),
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6.0),
                  ),
                  alignment: Alignment.center,
                  child: disclaimerAgreed
                      ? const AppIcon(
                          Icons.check,
                          size: 18,
                          color: Colors.black,
                        )
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'I have read and understood this.',
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
