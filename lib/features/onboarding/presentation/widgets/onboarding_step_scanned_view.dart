import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Matches Figma frame `2219:13759` (Onboarding Slide 5: "Scanned in 1.2s — Salmon Green Salad")
class OnboardingStepScannedView extends StatelessWidget {
  const OnboardingStepScannedView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),

          // Hero Image + Overlaid White Macro Ring Card
          SizedBox(
            height: 410,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Top Bowl Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(28.0),
                  child: Image.asset(
                    'assets/images/figma/img_33cfb093eb72.png',
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                ),

                // Top-left Pill: "● Scanned in 1.2s"
                Positioned(
                  top: 14,
                  left: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14.0,
                      vertical: 8.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 9,
                          height: 9,
                          decoration: const BoxDecoration(
                            color: Color(0xFF75AC86),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Scanned in 1.2s',
                          style: GoogleFonts.outfit(
                            color: Colors.black,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom Overlaid White Macro Card
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 18.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.28),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Left Calorie Ring (295 kcal)
                        SizedBox(
                          width: 112,
                          height: 112,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CustomPaint(
                                size: const Size(112, 112),
                                painter: _ScannedCalorieRingPainter(),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '295',
                                    style: GoogleFonts.barlowCondensed(
                                      color: Colors.black,
                                      fontSize: 26,
                                      fontWeight: FontWeight.w700,
                                      height: 1.0,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'kcal',
                                    style: GoogleFonts.outfit(
                                      color: Colors.black87,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 22),

                        // Right Macro Percentages
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildMacroLegendRow(
                                dotColor: const Color(0xFFD4756F),
                                label: 'Protein',
                                pct: '38%',
                              ),
                              const SizedBox(height: 12),
                              _buildMacroLegendRow(
                                dotColor: const Color(0xFFD4A95B),
                                label: 'Fat',
                                pct: '34%',
                              ),
                              const SizedBox(height: 12),
                              _buildMacroLegendRow(
                                dotColor: const Color(0xFF8AA7C4),
                                label: 'Carb',
                                pct: '28%',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Overline: "Lunch · logged"
          Text(
            'Lunch · logged',
            style: GoogleFonts.outfit(
              color: const Color(0xFF86B89A),
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),

          // Title: "Salmon Green Salad"
          Text(
            'Salmon Green Salad',
            style: GoogleFonts.barlowCondensed(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 8),

          // Subtitle: "295 kcal added to your day — no typing needed."
          Text(
            '295 kcal added to your day — no typing needed.',
            style: GoogleFonts.outfit(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 15,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildMacroLegendRow({
    required Color dotColor,
    required String label,
    required String pct,
  }) {
    return Row(
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.outfit(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Flexible(
            child: Text(
          pct,
          style: GoogleFonts.outfit(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        )),
      ],
    );
  }
}

class _ScannedCalorieRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 14) / 2;
    const strokeWidth = 13.0;

    // Base grey ring
    final basePaint = Paint()
      ..color = const Color(0xFFD9D9D9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, basePaint);

    // 4 Blue/Orange pill segments around top, bottom, left, right matching Figma 2219:13759
    final segmentPaint = Paint()
      ..color = const Color(0xFF8AA7C4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromCircle(center: center, radius: radius);
    for (final angle in [
      -math.pi / 2,
      0.0,
      math.pi / 2,
      math.pi,
    ]) {
      canvas.drawArc(rect, angle - 0.22, 0.44, false, segmentPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
