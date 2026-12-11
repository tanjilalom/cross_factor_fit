import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/figma_back_bar.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/widgets/sneaker_outline_painter.dart';

/// Matches Figma frame `2219:20011` (Workout Move Detail — "Barbell Back Squat & Pulse") 1:1
class WorkoutDetailScreen extends StatelessWidget {
  final String title;
  final String categorySubtitle;
  final String calories;
  final String setsReps;
  final String rest;

  const WorkoutDetailScreen({
    super.key,
    this.title = 'Barbell Back Squat & Pulse',
    this.categorySubtitle = 'Strength · Intense',
    this.calories = '144 kcal',
    this.setsReps = '3×10',
    this.rest = '60s',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        child: Stack(
          children: [
            const SneakerBackgroundGraphic(),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: figmaHorizontalInset(context)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 0),
                  // Top Bar: [< Back] ------ [🔔] [👑 Pro]
                  const FigmaBackBar(fallback: '/train'),
                  const SizedBox(height: 12),

                  // Screen Title: "Workouts"
                  Text(
                    'Workouts',
                    style: GoogleFonts.barlowCondensed(
                      color: Colors.white,
                      fontSize: 20,
                      height: 1.3,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Scrollable Content
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Hero Gym Photo
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20.0),
                            child: Image.asset(
                              'assets/images/figma/img_9906fb94de60.png',
                              width: double.infinity,
                              height: 270,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                height: 270,
                                color: const Color(0xFF222222),
                                alignment: Alignment.center,
                                child: const AppIcon(
                                  Icons.fitness_center_rounded,
                                  color: Colors.white54,
                                  size: 56,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),

                          // Move Title & Category
                          Text(
                            title,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            categorySubtitle,
                            style: GoogleFonts.outfit(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 18),

                          // 3 Metric Boxes (Calories, Sets x Reps, Rest)
                          Row(
                            children: [
                              Expanded(
                                child: _buildMetricBox(
                                  label: 'Calories',
                                  value: calories,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _buildMetricBox(
                                  label: 'Sets × Reps',
                                  value: setsReps,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _buildMetricBox(
                                  label: 'Rest',
                                  value: rest,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),

                          // Description
                          Text(
                            'Unlock full lower-body power with AI-monitored depth, tempo control, and real-time lumbar alignment cues.',
                            style: GoogleFonts.outfit(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 15,
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Muscle Group Chips
                          const Wrap(
                            spacing: 10.0,
                            runSpacing: 10.0,
                            children: [
                              _MuscleTag(label: 'Quads'),
                              _MuscleTag(label: 'Glutes'),
                              _MuscleTag(label: 'Core Stabilizers'),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // AI form cues
                          Text(
                            'AI form cues',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildCueRow(
                            'Lower hips 2 inches deeper to hit full rep range',
                          ),
                          const SizedBox(height: 10),
                          _buildCueRow(
                            'Keep chest lifted and shoulders packed back',
                          ),
                          const SizedBox(height: 10),
                          _buildCueRow(
                            'Drive evenly through both heels',
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),

                  // Bottom "Start with Coach" button
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16.0, top: 8.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: () => context.push('/train/setup'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                        child: Text(
                          'Start with Coach',
                          style: GoogleFonts.outfit(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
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

  Widget _buildMetricBox({
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 14.0),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: const Color(0xFF383838),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.outfit(
              color: Colors.white.withValues(alpha: 0.75),
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCueRow(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 2.0),
          child: AppIcon(
            Icons.check_rounded,
            color: Colors.white,
            size: 18,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.outfit(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 14.5,
              height: 1.35,
            ),
          ),
        ),
      ],
    );
  }
}

class _MuscleTag extends StatelessWidget {
  final String label;

  const _MuscleTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(
          color: const Color(0xFF383838),
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.outfit(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
