import '../../../../core/widgets/app_safe_area.dart';
import '../../../../core/widgets/figma_bottom_navigation.dart';
import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/widgets/app_top_header.dart';
import '../../../../core/widgets/sneaker_outline_painter.dart';

/// Matches Figma frame `2219:15277` (Voice coach locked) 1:1
class TrainLockedView extends StatelessWidget {
  const TrainLockedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBody: true,
      bottomNavigationBar: const FigmaBottomNavigation(selectedIndex: 2),
      body: AppSafeArea(
        child: Stack(
          children: [
            const SneakerBackgroundGraphic(),
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
                  figmaHorizontalInset(context), 110),
              child: Column(
                children: [
                  const AppTopHeader(
                    dateText: 'Tuesday, June 10',
                    title: 'Train',
                    bellBeforePro: true,
                  ),
                  const SizedBox(height: 24),

                  // 1. AI voice coach locked section
                  _buildLockedFeatureSection(
                    icon: Icons.mic_none_rounded,
                    title: 'AI voice coach',
                    subtitle:
                        'A coach that picks the right workout for\ntoday.',
                    bullets: const [
                      'AI workout picker by goal and\ntime',
                      'Voice cues for every set',
                      'Automatically logs finished\nsessions',
                    ],
                  ),
                  const SizedBox(height: 0),

                  // 2. AI challenges locked section
                  _buildLockedFeatureSection(
                    icon: Icons.emoji_events_outlined,
                    title: 'AI challenges',
                    subtitle:
                        'Streaks and challenges built around your\nprogress.',
                    bullets: const [
                      'Fresh daily challenges',
                      'Difficulty adapts to you',
                    ],
                  ),
                  const SizedBox(height: 0),

                  // 3. Workout log locked section
                  _buildLockedFeatureSection(
                    icon: Icons.fitness_center_rounded,
                    title: 'Workout log',
                    subtitle: 'Every session, minute and streak in one\nplace.',
                    bullets: const [
                      'Unlimited workout history',
                      'Weekly minutes and consistency',
                    ],
                  ),
                  const SizedBox(height: 28),

                  // Buy Premium Button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => context.push('/subscription'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Buy Premium',
                        style: GoogleFonts.outfit(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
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

  Widget _buildLockedFeatureSection({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<String> bullets,
  }) {
    return ColoredBox(
        color: Colors.black,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          child: Column(children: [
            SizedBox(
                width: 80,
                height: 80,
                child: Stack(clipBehavior: Clip.none, children: [
                  Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                          color: const Color(0xFF222222),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(color: const Color(0x408D8D8D)),
                          boxShadow: const [
                            BoxShadow(
                                color: Color(0x664B4B4B),
                                blurRadius: 4,
                                offset: Offset(0, 2))
                          ]),
                      alignment: Alignment.center,
                      child: AppIcon(icon, color: Colors.white, size: 32)),
                  Positioned(
                      left: 52,
                      top: 52,
                      child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black, width: 0),
                              boxShadow: const [
                                BoxShadow(color: Colors.black, spreadRadius: 4)
                              ]),
                          alignment: Alignment.center,
                          child: const AppIcon(Icons.lock_outline_rounded,
                              color: Colors.black, size: 14))),
                ])),
            const SizedBox(height: 24),
            Text('Locked feature',
                style: GoogleFonts.outfit(
                    color: const Color(0xFFD9D9D9),
                    fontSize: 12,
                    height: 18 / 12)),
            const SizedBox(height: 6),
            Text(title,
                style: GoogleFonts.barlowCondensed(
                    color: Colors.white,
                    fontSize: 28,
                    height: 34 / 28,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                    color: const Color(0xFFD9D9D9),
                    fontSize: 14,
                    height: 20 / 14)),
            const SizedBox(height: 24),
            Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0x408D8D8D)),
                    boxShadow: const [
                      BoxShadow(
                          color: Color(0x804B4B4B),
                          blurRadius: 12,
                          offset: Offset(0, 8))
                    ]),
                child: Column(children: [
                  for (var i = 0; i < bullets.length; i++)
                    Padding(
                        padding: EdgeInsets.only(top: i == 0 ? 0 : 10),
                        child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: Container(
                                      width: 20,
                                      height: 20,
                                      decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle),
                                      child: const AppIcon(Icons.check,
                                          color: Colors.black, size: 12))),
                              const SizedBox(width: 12),
                              Expanded(
                                  child: Text(bullets[i],
                                      style: GoogleFonts.outfit(
                                          color: Colors.white,
                                          fontSize: 14,
                                          height: 20 / 14))),
                            ])),
                ])),
          ]),
        ));
  }
}
