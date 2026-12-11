import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/widgets/app_top_header.dart';
import '../../../../core/widgets/sneaker_outline_painter.dart';

/// Home dashboard based on Figma frame `2219:14515`.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _waterOz = 40;
  final int _waterGoalOz = 84;
  bool _challengeDone = false;
  final TextEditingController _customWaterController = TextEditingController();

  @override
  void dispose() {
    _customWaterController.dispose();
    super.dispose();
  }

  void _addWater(int oz) {
    setState(() {
      _waterOz = (_waterOz + oz).clamp(0, 200);
    });
  }

  void _addCustomWater() {
    final parsed = int.tryParse(_customWaterController.text.trim());
    if (parsed != null && parsed > 0) {
      _addWater(parsed);
      _customWaterController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final filledSegments =
        ((_waterOz / _waterGoalOz) * 10).round().clamp(0, 10);

    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        bottom: false,
        child: Stack(
          children: [
            const SneakerBackgroundGraphic(),
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
                  figmaHorizontalInset(context), 110),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Top Header ("Tuesday, June 10" / "Good Morning, Enam" + 🔥 12 + 👑 Pro + 🔔)
                  const AppTopHeader(
                    dateText: 'Tuesday, June 10',
                    title: 'Good Morning, Enam',
                    streakCount: 12,
                  ),
                  const SizedBox(height: 18),

                  // 2. Daily wellness Card (`You're on track` + 78% dual concentric rings)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20.0),
                    decoration: _cardDecoration(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Daily wellness',
                          style: GoogleFonts.outfit(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "You're on track",
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            // Concentric Dual Ring (78%)
                            SizedBox(
                              width: 144,
                              height: 144,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  CustomPaint(
                                    size: const Size(144, 144),
                                    painter: _DualWellnessRingPainter(
                                      caloriesProgress: 1440 / 2000,
                                      exerciseProgress: 32 / 50,
                                    ),
                                  ),
                                  Text(
                                    '78%',
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 24),
                            // Legend Column
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Calories
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 10,
                                    alignment: WrapAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      Container(
                                        width: 9,
                                        height: 9,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFD9D9D9),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        'Calories',
                                        style: GoogleFonts.outfit(
                                          color: Colors.white,
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  RichText(
                                    text: TextSpan(
                                      style: GoogleFonts.outfit(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      children: const [
                                        TextSpan(
                                          text: '1,440',
                                          style: TextStyle(
                                            color: Color(0xFFD4756F),
                                          ),
                                        ),
                                        TextSpan(
                                          text: ' / ',
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        TextSpan(
                                          text: '2,000 Cal',
                                          style: TextStyle(
                                            color: Color(0xFF8E9592),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  // Exercise
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 10,
                                    alignment: WrapAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      Container(
                                        width: 9,
                                        height: 9,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFD9D9D9),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        'Exercise',
                                        style: GoogleFonts.outfit(
                                          color: Colors.white,
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  RichText(
                                    text: TextSpan(
                                      style: GoogleFonts.outfit(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      children: const [
                                        TextSpan(
                                          text: '32',
                                          style: TextStyle(
                                            color: Color(0xFFD4A95B),
                                          ),
                                        ),
                                        TextSpan(
                                          text: ' / ',
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        TextSpan(
                                          text: '50 min',
                                          style: TextStyle(
                                            color: Color(0xFF8E9592),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 3. Today's training Card ("Gentle Strength" + "Start workout")
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20.0),
                    decoration: _cardDecoration(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              alignment: Alignment.center,
                              child: const AppIcon(
                                Icons.fitness_center_rounded,
                                color: Colors.black,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Today's training",
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFFF7F7F7),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Gentle Strength',
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          '25 min · Low impact · 6 moves',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFFF7F7F7),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: () => context.go('/train'),
                            style: _whiteButtonStyle(),
                            child: Text(
                              'Start workout',
                              style: GoogleFonts.outfit(
                                color: Colors.black,
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  // 4. Section Header: "Check-in"
                  Padding(
                    padding: const EdgeInsets.only(left: 2.0, bottom: 12.0),
                    child: Text(
                      'Check-in',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  // 5. Hydration / Water Card (40 / 84 oz, 10 segments, +8/+16/+24, Custom amount)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20.0),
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
                            RichText(
                              text: TextSpan(
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                ),
                                children: [
                                  TextSpan(
                                    text: '$_waterOz ',
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '/ $_waterGoalOz oz',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      color:
                                          Colors.white.withValues(alpha: 0.8),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            RichText(
                              text: TextSpan(
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                ),
                                children: [
                                  const TextSpan(
                                    text: '38',
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '/100',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      color:
                                          Colors.white.withValues(alpha: 0.8),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // 10 Capsule Segments
                        Row(
                          children: List.generate(10, (index) {
                            final isFilled = index < filledSegments;
                            return Expanded(
                              child: Container(
                                height: 34,
                                margin: EdgeInsets.only(
                                  right: index < 9 ? 6.0 : 0.0,
                                ),
                                decoration: BoxDecoration(
                                  color: isFilled
                                      ? Colors.white
                                      : const Color(0xFF000000),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 14),

                        // 3 Quick-Add Water Buttons (+8, +16, +24)
                        Row(
                          children: [
                            Expanded(
                              child: _buildQuickWaterButton(
                                label: '+8',
                                onTap: () => _addWater(8),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _buildQuickWaterButton(
                                label: '+16',
                                onTap: () => _addWater(16),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _buildQuickWaterButton(
                                label: '+24',
                                onTap: () => _addWater(24),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Custom Amount Input + [+] Button
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 48,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF080909),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                alignment: Alignment.centerLeft,
                                child: TextField(
                                  controller: _customWaterController,
                                  keyboardType: TextInputType.number,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    isDense: true,
                                    hintText: 'Custom amount (oz)',
                                    hintStyle: GoogleFonts.outfit(
                                      color:
                                          Colors.white.withValues(alpha: 0.7),
                                      fontSize: 13.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            InkWell(
                              onTap: _addCustomWater,
                              borderRadius: BorderRadius.circular(12.0),
                              child: Container(
                                width: 52,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                alignment: Alignment.center,
                                child: const AppIcon(
                                  Icons.add_rounded,
                                  color: Colors.black,
                                  size: 24,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 6. Weight Card ("159.6 lbs", "▼ 1.8 lbs this week", "Update")
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20.0),
                    decoration: _cardDecoration(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Weight',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                            ),
                            children: const [
                              TextSpan(
                                text: '159.6 ',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: 'lbs',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '▼ 1.8 lbs this week',
                          style: GoogleFonts.outfit(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: () =>
                                context.push('/profile/log-weight'),
                            style: _whiteButtonStyle(),
                            child: Text(
                              'Update',
                              style: GoogleFonts.outfit(
                                color: Colors.black,
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 7. Sleep Card ("Sleep" + "7h 15m")
                  InkWell(
                    onTap: () => context.go('/recover'),
                    borderRadius: BorderRadius.circular(22.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20.0,
                        vertical: 18.0,
                      ),
                      decoration: _cardDecoration(),
                      child: Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                            alignment: Alignment.center,
                            child: const AppIcon(
                              Icons.nightlight_outlined,
                              color: Colors.black,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              'Sleep',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(
                            '7h 15m',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // 8. Section Header: "For you today"
                  Padding(
                    padding: const EdgeInsets.only(left: 2.0, bottom: 12.0),
                    child: Text(
                      'For you today',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  // 9. Challenge Card ("20 Wall Push-ups" + "Mark as done")
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20.0),
                    decoration: _cardDecoration(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Challenge',
                          style: GoogleFonts.outfit(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '20 Wall Push-ups',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Easy on joints, great for arms and chest.',
                          style: GoogleFonts.outfit(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _challengeDone = !_challengeDone;
                              });
                            },
                            style: _whiteButtonStyle(),
                            child: Text(
                              _challengeDone ? 'Completed ✓' : 'Mark as done',
                              style: GoogleFonts.outfit(
                                color: Colors.black,
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 10. Verse of the day Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20.0),
                    decoration: _cardDecoration(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Verse of the day',
                          style: GoogleFonts.outfit(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 12,
                            height: 1.5,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '"She is clothed with strength and dignity, and she laughs without fear of the future."',
                          style: GoogleFonts.lora(
                            fontStyle: FontStyle.italic,
                            color: Colors.white,
                            fontSize: 18,
                            height: 28 / 18,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                'Proverbs 31:25',
                                style: GoogleFonts.outfit(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  fontSize: 12,
                                  height: 1.5,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              height: 52,
                              child: ElevatedButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Proverbs 31:25 copied to share!',
                                      ),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  elevation: 0,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  'Share',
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
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 11. Health tip Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20.0),
                    decoration: _cardDecoration(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Health tip',
                          style: GoogleFonts.outfit(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Stretch for 5 minutes after sitting for an hour. Your back and knees will thank you.',
                          style: GoogleFonts.lora(
                            fontStyle: FontStyle.italic,
                            color: Colors.white,
                            fontSize: 18,
                            height: 28 / 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // 12. Premium Banner Card ("Unlock your full plan")
                  Container(
                    width: double.infinity,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCDFE0),
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                    child: Stack(
                      children: [
                        // Subtle light circular graphic on right
                        Positioned(
                          right: -40,
                          top: -30,
                          child: Container(
                            width: 170,
                            height: 170,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.35),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // "[👑 Premium]" white pill
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                  vertical: 6.0,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const AppIcon(
                                      Icons.workspace_premium_outlined,
                                      size: 16,
                                      color: Colors.black,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Premium',
                                      style: GoogleFonts.outfit(
                                        color: Colors.black,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                'Unlock your full plan',
                                style: GoogleFonts.barlowCondensed(
                                  color: Colors.black,
                                  fontSize: 25,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Personal coaching, 200+ workouts, and\ndetailed health reports.',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFF1E201F),
                                  fontSize: 14.5,
                                  height: 1.4,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 18),
                              SizedBox(
                                width: double.infinity,
                                height: 52,
                                child: ElevatedButton(
                                  onPressed: () =>
                                      context.push('/subscription'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                  ),
                                  child: Text(
                                    'Try 7 days free',
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Center(
                                child: Text(
                                  'Then \$9.99/month · Cancel anytime',
                                  style: GoogleFonts.outfit(
                                    color: Colors.black87,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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

  Widget _buildQuickWaterButton({
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: const Color(0xFF080909),
          borderRadius: BorderRadius.circular(12.0),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppIcon(
              Icons.water_drop_outlined,
              color: Color(0xFF8AA7C4),
              size: 17,
            ),
            const SizedBox(width: 4),
            Flexible(
                child: Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            )),
          ],
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: const Color(0xFF222222),
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(
          color: Color(0x804B4B4B),
          offset: Offset(0, 8),
          blurRadius: 12,
        ),
      ],
      border: Border.all(
        color: const Color(0x408D8D8D),
        width: 1.0,
      ),
    );
  }

  ButtonStyle _whiteButtonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}

class _DualWellnessRingPainter extends CustomPainter {
  final double caloriesProgress;
  final double exerciseProgress;

  _DualWellnessRingPainter({
    required this.caloriesProgress,
    required this.exerciseProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const strokeW = 11.0;
    final outerRadius = (size.width - strokeW) / 2;
    final innerRadius = outerRadius - strokeW - 6.0;

    final trackPaint = Paint()
      ..color = const Color(0xFF333635)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW;

    // Draw background tracks
    canvas.drawCircle(center, outerRadius, trackPaint);
    canvas.drawCircle(center, innerRadius, trackPaint);

    // Outer arc (Calories - Coral)
    final outerPaint = Paint()
      ..color = const Color(0xFFD4756F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRadius),
      -math.pi / 2,
      2 * math.pi * 0.32,
      false,
      outerPaint,
    );

    // Inner arc (Exercise - Gold)
    final innerPaint = Paint()
      ..color = const Color(0xFFD4A95B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: innerRadius),
      -math.pi / 2,
      2 * math.pi * 0.48,
      false,
      innerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _DualWellnessRingPainter oldDelegate) =>
      oldDelegate.caloriesProgress != caloriesProgress ||
      oldDelegate.exerciseProgress != exerciseProgress;
}
