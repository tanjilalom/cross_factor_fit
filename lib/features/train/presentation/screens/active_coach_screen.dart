import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/adaptive_card_row.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/widgets/sneaker_outline_painter.dart';

/// Matches all 9 Figma Active Voice Coach & Manual Set frames:
/// - `2219:20193`: Manual Weight & Equipment entry mode
/// - `2219:20287`: Get ready · Set 1 (Gym background)
/// - `2273:1943`: Get ready · Set 1 · PAUSED (Gym background)
/// - `2219:21314`: Get ready · Set 1 (3D Anatomy background)
/// - `2219:20379`: Active Rep Counting (2 of 10 + "DONE ✓ Spine neutral — depth below parallel achieved")
/// - `2219:20765`: Timed Exercise Ring (37 seconds)
/// - `2219:20575`: Set complete (Checkmark circle)
/// - `2219:20469`: Rest · next set 2/3 (51 + 30s/60s/90s/+15s + Start now)
/// - `2219:20668`: Up next move 2 (High-Cadence Rope & Boxer Step + Start now)
class ActiveCoachScreen extends StatefulWidget {
  final int initialPhase;

  const ActiveCoachScreen({
    super.key,
    this.initialPhase = 0,
  });

  @override
  State<ActiveCoachScreen> createState() => _ActiveCoachScreenState();
}

class _ActiveCoachScreenState extends State<ActiveCoachScreen> {
  /// Phases 0..8 corresponding to the 9 Figma frames:
  /// 0 = Get ready (Gym bg, `2219:20287`)
  /// 1 = Paused (Gym bg, `2273:1943`)
  /// 2 = Get ready (3D Anatomy bg, `2219:21314`)
  /// 3 = Active Reps 2/10 (`2219:20379`)
  /// 4 = Timed Ring 37s (`2219:20765`)
  /// 5 = Set Complete (`2219:20575`)
  /// 6 = Rest Countdown 51s (`2219:20469`)
  /// 7 = Up Next Move 2 (`2219:20668`)
  /// 8 = Manual Weight & Equipment Log (`2219:20193`)
  late int _phase;
  bool _isFemaleVoice = true;
  int _weightLb = 100;
  String _selectedEquipment = 'Gym';
  String _selectedRestPill = '60s';

  @override
  void initState() {
    super.initState();
    _phase = widget.initialPhase;
  }

  void _nextPhase() {
    setState(() {
      _phase = (_phase + 1) % 9;
    });
  }

  @override
  void didUpdateWidget(covariant ActiveCoachScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialPhase != widget.initialPhase) {
      _phase = widget.initialPhase;
    }
  }

  void _prevPhase() {
    setState(() {
      _phase = (_phase - 1 + 9) % 9;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isTwoReps = _phase == 3 || _phase == 4;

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
                  // Top Bar: [< Back] + Quick Phase Switcher for testing all 9 Figma states
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go('/train');
                          }
                        },
                        borderRadius: BorderRadius.circular(22.0),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFF222222),
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFF383838)),
                          ),
                          alignment: Alignment.center,
                          child: const AppIcon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 17,
                          ),
                        ),
                      ),
                      const Spacer(),
                      // Subtle pill to toggle Manual Weight View (`2219:20193`) vs Coach View
                      const SizedBox.shrink(),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Title: "Workouts"
                  Text(
                    'Workouts',
                    style: GoogleFonts.barlowCondensed(
                      color: Colors.white,
                      fontSize: 20,
                      height: 1.3,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Move Header + Move 1/5
                  Wrap(
                    spacing: 8,
                    runSpacing: 10,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        'Barbell Back Squat & Pulse',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 12,
                          height: 1.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Move 1/5',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 12,
                          height: 1.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // 5 Move Progress Segments (1st segment white, 4 dark)
                  Row(
                    children: List.generate(5, (index) {
                      return Expanded(
                        child: Container(
                          height: 4.5,
                          margin: EdgeInsets.only(right: index < 4 ? 6.0 : 0.0),
                          decoration: BoxDecoration(
                            color: index == 0
                                ? Colors.white
                                : const Color(0xFF222222),
                            borderRadius: BorderRadius.circular(2.5),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 14),

                  // 3 Metric Boxes Row: Reps | Set | Elapsed
                  Row(
                    children: [
                      Expanded(
                        child: _buildTopMetricTile(
                          label: 'Reps',
                          value: isTwoReps ? '2 of 10' : '0 of 10',
                          progress: isTwoReps ? 0.2 : 0.0,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildTopMetricTile(
                          label: 'Set',
                          value: '1 / 3',
                          progress: 0.38,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildTopMetricTile(
                          label: 'Elapsed',
                          value: '00:02',
                          progress: 0.0,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Body Content (Either Manual Set View `2219:20193` or Active Coach Viewport)
                  Expanded(
                    child: _phase == 8
                        ? _buildManualWeightEquipmentView()
                        : LayoutBuilder(builder: (context, constraints) {
                            return SingleChildScrollView(
                                child: SizedBox(
                              height: constraints.maxHeight
                                  .clamp(640.0, double.infinity),
                              child: _buildCoachViewportAndControls(),
                            ));
                          }),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopMetricTile({
    required String label,
    required String value,
    required double progress,
  }) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: const Color(0xFF000000),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: const Color(0xFF222222),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.outfit(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 12,
              height: 16 / 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 0),
          Text(
            value,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 14,
              height: 1.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 4,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF222222),
              borderRadius: BorderRadius.circular(2.0),
            ),
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: progress.clamp(0.0, 1.0),
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Frame `2219:20193` (Weight + Last Time + Training equipment's + Done)
  Widget _buildManualWeightEquipmentView() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AdaptiveCardRow(
            children: [
              // Weight card
              Expanded(
                flex: 62,
                child: Container(
                  padding: const EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: const Color(0xFF383838)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Weight or something related',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () {
                              if (_weightLb >= 5) {
                                setState(() => _weightLb -= 5);
                              }
                            },
                            borderRadius: BorderRadius.circular(22.0),
                            child: Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color(0xFF222222),
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: const Color(0xFF383838)),
                              ),
                              alignment: Alignment.center,
                              child: Container(
                                width: 16,
                                height: 2.5,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Text(
                            '${_weightLb}lb',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          InkWell(
                            onTap: () => setState(() => _weightLb += 5),
                            borderRadius: BorderRadius.circular(22.0),
                            child: Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color(0xFF222222),
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: const Color(0xFF383838)),
                              ),
                              alignment: Alignment.center,
                              child: const AppIcon(
                                Icons.add_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Last Time card
              Expanded(
                flex: 38,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14.0,
                    vertical: 22.0,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: const Color(0xFF383838)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Last Time',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '100lb x 8reps',
                        style: GoogleFonts.outfit(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Training equipment's card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18.0),
            decoration: BoxDecoration(
              color: const Color(0xFF222222),
              borderRadius: BorderRadius.circular(18.0),
              border: Border.all(color: const Color(0xFF383838)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Training equipment's",
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10.0,
                  runSpacing: 10.0,
                  children:
                      ['Gym', "Homemade equipment's", 'Body weight'].map((eq) {
                    final isSelected = _selectedEquipment == eq;
                    return InkWell(
                      onTap: () => setState(() => _selectedEquipment = eq),
                      borderRadius: BorderRadius.circular(20.0),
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
                          eq,
                          style: GoogleFonts.outfit(
                            color: isSelected ? Colors.black : Colors.white,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Done Button
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: () => setState(() => _phase = 0),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.0),
                ),
              ),
              child: Text(
                'Done',
                style: GoogleFonts.outfit(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Active Coach Viewport + Bottom Transport Controls (Phases 0..7)
  Widget _buildCoachViewportAndControls() {
    final useGymPhoto = _phase == 0 || _phase == 1;
    final showTopCameraBanner = _phase != 4;
    final showBottomMarkSetDone = _phase == 3 || _phase == 4;

    return Column(
      children: [
        // Main Viewport Card
        Expanded(
          child: GestureDetector(
            onTap: _nextPhase,
            child: Container(
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0xFF2E3130),
                borderRadius: BorderRadius.circular(22.0),
                border: Border.all(
                  color: const Color(0xFF3E4240),
                  width: 1.2,
                ),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Background Image (Gym Photo for phases 0-1, 3D Anatomy Squat for phases 2-7)
                  Image.asset(
                    useGymPhoto
                        ? 'assets/images/figma/img_9906fb94de60.png'
                        : 'assets/images/figma/img_c0363e02c392.png',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFF2B2E2D),
                    ),
                  ),

                  // Dark overlay tint (lighter on phase 3 active rep counting)
                  Container(
                    color: _phase == 3
                        ? Colors.black.withValues(alpha: 0.08)
                        : Colors.black.withValues(alpha: 0.65),
                  ),

                  // Top "Camera unavailable — AI is simulating tracking" pill
                  if (showTopCameraBanner)
                    Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 14.0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 8.0,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                          child: Text(
                            'Camera unavailable — AI is simulating tracking',
                            style: GoogleFonts.outfit(
                              color: Colors.white.withValues(alpha: 0.65),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),

                  // Center Overlay Content based on Phase
                  _buildPhaseCenterOverlay(),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Voice Gender Pill + Restart Pill Row
        Wrap(
          spacing: 8,
          runSpacing: 10,
          alignment: WrapAlignment.spaceBetween,
          children: [
            // [ female | male ]
            Container(
              height: 40,
              padding: const EdgeInsets.all(4.0),
              decoration: BoxDecoration(
                color: const Color(0xFF000000),
                borderRadius: BorderRadius.circular(20.0),
                border: Border.all(color: const Color(0xFF383838)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _isFemaleVoice = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color:
                            _isFemaleVoice ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Text(
                        'female',
                        style: GoogleFonts.outfit(
                          color: _isFemaleVoice ? Colors.black : Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _isFemaleVoice = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color:
                            !_isFemaleVoice ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Text(
                        'male',
                        style: GoogleFonts.outfit(
                          color: !_isFemaleVoice ? Colors.black : Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // [ ↻ Restart ]
            InkWell(
              onTap: () => setState(() => _phase = 0),
              borderRadius: BorderRadius.circular(20.0),
              child: Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(20.0),
                  border: Border.all(color: const Color(0xFF383838)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const AppIcon(
                      Icons.refresh_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Restart',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Media Transport Controls: [ |◁ ]   [ ⏸ / ▶ ]   [ ▷| ]
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: _prevPhase,
              borderRadius: BorderRadius.circular(24.0),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF000000),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF383838)),
                ),
                alignment: Alignment.center,
                child: const AppIcon(
                  Icons.skip_previous_outlined,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
            const SizedBox(width: 24),
            InkWell(
              onTap: () {
                setState(() {
                  if (_phase == 1) {
                    _phase = 0;
                  } else if (_phase == 0) {
                    _phase = 1;
                  } else {
                    _nextPhase();
                  }
                });
              },
              borderRadius: BorderRadius.circular(40.0),
              child: Container(
                width: 78,
                height: 78,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withValues(alpha: 0.2),
                      blurRadius: 20,
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: AppIcon(
                  _phase == 1 ? Icons.play_arrow_outlined : Icons.pause_rounded,
                  color: Colors.black,
                  size: 34,
                ),
              ),
            ),
            const SizedBox(width: 24),
            InkWell(
              onTap: _nextPhase,
              borderRadius: BorderRadius.circular(24.0),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF000000),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF383838)),
                ),
                alignment: Alignment.center,
                child: const AppIcon(
                  Icons.skip_next_outlined,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          ],
        ),

        if (showBottomMarkSetDone) ...[
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () => setState(() => _phase = 5),
            child: Text(
              'Mark set done',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
        const SizedBox(height: 14),
      ],
    );
  }

  Widget _buildPhaseCenterOverlay() {
    switch (_phase) {
      case 0: // `2219:20287`
      case 1: // `2273:1943`
      case 2: // `2219:21314`
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Get ready · Set 1',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '1',
                style: GoogleFonts.barlowCondensed(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (_phase == 1) ...[
                const SizedBox(height: 8),
                Text(
                  'PAUSED',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFD4756F),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ],
          ),
        );

      case 3: // `2219:20379` Active Rep Counting + Bottom White Toast
        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 18.0,
                vertical: 16.0,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Text(
                'DONE ✓ Spine neutral — depth below\nparallel achieved',
                style: GoogleFonts.outfit(
                  color: Colors.black,
                  fontSize: 15,
                  height: 1.4,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        );

      case 4: // `2219:20765` Timed Exercise Ring (37 seconds)
        return Center(
          child: SizedBox(
            width: 190,
            height: 190,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(190, 190),
                  painter: _TimedCountdownRingPainter(progress: 0.5),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '37',
                      style: GoogleFonts.barlowCondensed(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'seconds',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );

      case 5: // `2219:20575` Set complete
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Set complete',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: 82,
                height: 82,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const AppIcon(
                  Icons.check_rounded,
                  color: Colors.black,
                  size: 38,
                ),
              ),
            ],
          ),
        );

      case 6: // `2219:20469` Rest · next set 2/3
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Rest · next set 2/3',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '51',
                style: GoogleFonts.barlowCondensed(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                alignment: WrapAlignment.center,
                runSpacing: 8,
                children: ['30s', '60s', '90s', '+15s'].map((pill) {
                  final isSelected = _selectedRestPill == pill;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedRestPill = pill),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 8.0,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF222222),
                          borderRadius: BorderRadius.circular(
                            isSelected ? 18.0 : 10.0,
                          ),
                          border: Border.all(
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF3E4240),
                          ),
                        ),
                        child: Text(
                          pill,
                          style: GoogleFonts.outfit(
                            color: isSelected ? Colors.black : Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: 116,
                height: 44,
                child: ElevatedButton(
                  onPressed: _nextPhase,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  child: Text(
                    'Start now',
                    style: GoogleFonts.outfit(
                      color: Colors.black,
                      fontSize: 12,
                      height: 1.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );

      case 7: // `2219:20668` Up next move 2
      default:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Up next move',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '2',
                style: GoogleFonts.barlowCondensed(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'High-Cadence Rope & Boxer Step',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: 116,
                height: 44,
                child: ElevatedButton(
                  onPressed: () => setState(() => _phase = 0),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  child: Text(
                    'Start now',
                    style: GoogleFonts.outfit(
                      color: Colors.black,
                      fontSize: 12,
                      height: 1.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
    }
  }
}

class _TimedCountdownRingPainter extends CustomPainter {
  final double progress;

  _TimedCountdownRingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 14) / 2;

    final trackPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7.0;
    canvas.drawCircle(center, radius, trackPaint);

    final arcPaint = Paint()
      ..color = const Color(0xFFD9D9D9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7.0
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _TimedCountdownRingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
