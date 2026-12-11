import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/figma_back_bar.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/widgets/sneaker_outline_painter.dart';

/// Matches Figma frame `2219:20082` (Set/Rep Configuration — "Barbell Back Squat & Pulse") 1:1
class WorkoutSetupScreen extends StatefulWidget {
  const WorkoutSetupScreen({super.key});

  @override
  State<WorkoutSetupScreen> createState() => _WorkoutSetupScreenState();
}

class _WorkoutSetupScreenState extends State<WorkoutSetupScreen> {
  int _sets = 3;
  int _reps = 10;
  String _selectedRest = '60 sec';
  String _selectedUpNext = 'Explosive Tempo Push-Ups';
  bool _isFemaleVoice = true;

  static const List<String> _restOptions = ['30 sec', '60 sec', '90 sec'];
  static const List<String> _upNextMoves = [
    'Explosive Tempo Push-Ups',
    'High-Cadence Rope & Boxer Step',
    'Renegade Core Row & Hold',
    'Thoracic & Hip Recovery Flow',
  ];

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
                  // Top Bar
                  const FigmaBackBar(fallback: '/train'),
                  const SizedBox(height: 12),

                  Text(
                    'Workouts',
                    style: GoogleFonts.barlowCondensed(
                      color: Colors.white,
                      fontSize: 20,
                      height: 1.3,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),

                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Move Summary Row
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16.0),
                                child: Image.asset(
                                  'assets/images/figma/img_9906fb94de60.png',
                                  width: 68,
                                  height: 68,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    width: 68,
                                    height: 68,
                                    color: const Color(0xFF222222),
                                    child: const AppIcon(
                                      Icons.fitness_center_rounded,
                                      color: Colors.white54,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Barbell Back Squat & Pulse',
                                      style: GoogleFonts.outfit(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'AI suggests 3 sets × 10 reps · rest 60s',
                                      style: GoogleFonts.outfit(
                                        color:
                                            Colors.white.withValues(alpha: 0.8),
                                        fontSize: 13.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),

                          // Sets Card
                          _buildStepperCard(
                            label: 'Sets',
                            value: _sets,
                            onDecrement: () {
                              if (_sets > 1) setState(() => _sets--);
                            },
                            onIncrement: () {
                              if (_sets < 10) setState(() => _sets++);
                            },
                          ),
                          const SizedBox(height: 12),

                          // Reps Card
                          _buildStepperCard(
                            label: 'Reps',
                            value: _reps,
                            onDecrement: () {
                              if (_reps > 1) setState(() => _reps--);
                            },
                            onIncrement: () {
                              if (_reps < 50) setState(() => _reps++);
                            },
                          ),
                          const SizedBox(height: 12),

                          // Rest between sets Card
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(18.0),
                            decoration: _cardDecoration(),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Rest between sets',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 10,
                                  alignment: WrapAlignment.spaceBetween,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: _restOptions.map((opt) {
                                    final isSelected = _selectedRest == opt;
                                    return Padding(
                                      padding:
                                          const EdgeInsets.only(right: 10.0),
                                      child: InkWell(
                                        onTap: () =>
                                            setState(() => _selectedRest = opt),
                                        borderRadius:
                                            BorderRadius.circular(20.0),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 18.0,
                                            vertical: 10.0,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? Colors.white
                                                : const Color(0xFF040505),
                                            borderRadius: BorderRadius.circular(
                                              isSelected ? 20.0 : 12.0,
                                            ),
                                          ),
                                          child: Text(
                                            opt,
                                            style: GoogleFonts.outfit(
                                              color: isSelected
                                                  ? Colors.black
                                                  : Colors.white,
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Up next moves Card
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(18.0),
                            decoration: _cardDecoration(),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 10,
                                  alignment: WrapAlignment.spaceBetween,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      'Up next moves',
                                      style: GoogleFonts.outfit(
                                        color: Colors.white,
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      '2 moves total',
                                      style: GoogleFonts.outfit(
                                        color: Colors.white
                                            .withValues(alpha: 0.75),
                                        fontSize: 13.5,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                ..._upNextMoves.map((move) {
                                  final isSelected = _selectedUpNext == move;
                                  return Padding(
                                    padding:
                                        const EdgeInsets.only(bottom: 10.0),
                                    child: InkWell(
                                      onTap: () => setState(
                                          () => _selectedUpNext = move),
                                      borderRadius: BorderRadius.circular(20.0),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 18.0,
                                          vertical: 11.0,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? Colors.white
                                              : const Color(0xFF040505),
                                          borderRadius: BorderRadius.circular(
                                            isSelected ? 22.0 : 12.0,
                                          ),
                                        ),
                                        child: Text(
                                          move,
                                          style: GoogleFonts.outfit(
                                            color: isSelected
                                                ? Colors.black
                                                : Colors.white,
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Voice coach Card
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(18.0),
                            decoration: _cardDecoration(),
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 10,
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Voice coach',
                                      style: GoogleFonts.outfit(
                                        color: Colors.white,
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      'Sound on',
                                      style: GoogleFonts.outfit(
                                        color: Colors.white
                                            .withValues(alpha: 0.75),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  height: 40,
                                  padding: const EdgeInsets.all(4.0),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF141615),
                                    borderRadius: BorderRadius.circular(20.0),
                                    border: Border.all(
                                      color: const Color(0xFF383838),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      GestureDetector(
                                        onTap: () => setState(
                                          () => _isFemaleVoice = true,
                                        ),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 18.0,
                                          ),
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: _isFemaleVoice
                                                ? Colors.white
                                                : Colors.transparent,
                                            borderRadius:
                                                BorderRadius.circular(16.0),
                                          ),
                                          child: Text(
                                            'female',
                                            style: GoogleFonts.outfit(
                                              color: _isFemaleVoice
                                                  ? Colors.black
                                                  : Colors.white,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () => setState(
                                          () => _isFemaleVoice = false,
                                        ),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 18.0,
                                          ),
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: !_isFemaleVoice
                                                ? Colors.white
                                                : Colors.transparent,
                                            borderRadius:
                                                BorderRadius.circular(16.0),
                                          ),
                                          child: Text(
                                            'male',
                                            style: GoogleFonts.outfit(
                                              color: !_isFemaleVoice
                                                  ? Colors.black
                                                  : Colors.white,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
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
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),

                  // Bottom "Begin" Button
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16.0, top: 8.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: () => context.push('/train/active-coach'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                        child: Text(
                          'Begin',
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

  Widget _buildStepperCard({
    required String label,
    required int value,
    required VoidCallback onDecrement,
    required VoidCallback onIncrement,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 14.0),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 15.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          InkWell(
            onTap: onDecrement,
            borderRadius: BorderRadius.circular(24.0),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF222222),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF383838)),
              ),
              alignment: Alignment.center,
              child: Container(
                width: 18,
                height: 2.5,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(
            width: 56,
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          InkWell(
            onTap: onIncrement,
            borderRadius: BorderRadius.circular(24.0),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF222222),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF383838)),
              ),
              alignment: Alignment.center,
              child: const AppIcon(
                Icons.add_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: const Color(0xFF222222),
      borderRadius: BorderRadius.circular(18.0),
      border: Border.all(
        color: const Color(0xFF383838),
        width: 1.0,
      ),
    );
  }
}
