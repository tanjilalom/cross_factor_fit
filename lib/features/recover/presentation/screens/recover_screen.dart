import '../../../../core/widgets/app_icon.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/widgets/app_top_header.dart';
import '../../../../core/widgets/app_safe_area.dart';
import '../widgets/recovery_journal_sheet.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/sleep_log_modal.dart';
import 'recover_locked_view.dart';

/// Matches Figma "Recovery" frames (2219:16865, 2219:17275, 2219:17704, 2219:18114) and "Recovery locked" (2219:15028) 1:1.
class RecoverScreen extends StatefulWidget {
  const RecoverScreen({super.key});

  @override
  State<RecoverScreen> createState() => _RecoverScreenState();
}

class _RecoverScreenState extends State<RecoverScreen> {
  RecoveryReflection _reflection = const RecoveryReflection();

  Future<void> _showReflection() async {
    final entry = await RecoveryJournalSheet.show(context, _reflection);
    if (entry != null && mounted) setState(() => _reflection = entry);
  }

  bool _isLocked = false;
  bool _isMorning = true; // Morning vs Evening toggle
  int? _selectedMoodIndex;
  String? _activeSound; // Selecting a sound opens the mixer (2219:18114).
  String _selectedTimerPill = '15m';
  String _selectedWeekTab = 'Sleep'; // Sleep | Mood | Mindful

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
              figmaHorizontalInset(context), 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Header
              AppTopHeader(
                  title: _isLocked ? 'Recovery' : 'Recover',
                  bellBeforePro: true,
                  onProTap: () => setState(() => _isLocked = !_isLocked)),
              const SizedBox(height: 20),

              // Learn section
              const Text(
                'Learn',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => context.push('/recover/tutorial'),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFF333333)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const AppIcon(
                          Icons.menu_book_rounded,
                          color: Colors.black,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'How recovery works',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              '5 short steps · 1 min',
                              style: TextStyle(
                                color: Color(0xFF9E9E9E),
                                fontSize: 11.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const AppIcon(
                        Icons.chevron_right,
                        color: Colors.white,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),

              // Quote
              Center(
                child: Text(
                  '“Rest is not idleness. It is how\nstrength returns.”',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lora(
                    fontStyle: FontStyle.italic,
                    color: const Color(0xFFE0E0E0),
                    fontSize: 18,
                    height: 28 / 18,
                  ),
                ),
              ),
              const SizedBox(height: 22),

              // Recovery Score Card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF333333)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 96,
                          height: 96,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CustomPaint(
                                size: const Size(96, 96),
                                painter: _RecoveryGoldRingPainter(
                                  progress: 0.52,
                                ),
                              ),
                              const Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '52',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      height: 26 / 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    '/ 100',
                                    style: TextStyle(
                                      color: Color(0xFF9E9E9E),
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 18),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Recovery today',
                                style: TextStyle(
                                  color: Color(0xFF9E9E9E),
                                  fontSize: 11.5,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Recovering',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  height: 26 / 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'A slow breath session and\nan early night will lift you.',
                                style: TextStyle(
                                  color: Color(0xFF9E9E9E),
                                  fontSize: 12.5,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    const Divider(color: Color(0xFF333333), height: 1),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        const Expanded(
                          child: _RecoverMiniMetric(
                            label: 'Sleep',
                            value: '6.9h',
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 32,
                          color: const Color(0xFF333333),
                        ),
                        const Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(left: 14),
                            child: _RecoverMiniMetric(
                              label: 'Mood',
                              value: '—',
                            ),
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 32,
                          color: const Color(0xFF333333),
                        ),
                        const Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(left: 14),
                            child: _RecoverMiniMetric(
                              label: 'Mindful',
                              value: '0 min',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              if (!_isLocked) ...[
                const SizedBox(height: 22),

                // Start your day / End your day + Morning/Evening Segmented Toggle
                Wrap(
                  spacing: 8,
                  runSpacing: 10,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      _isMorning ? 'Start your day' : 'End your day',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Container(
                      constraints: const BoxConstraints(minHeight: 36),
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Wrap(
                        children: [
                          GestureDetector(
                            onTap: () => setState(() => _isMorning = true),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: _isMorning
                                    ? Colors.black
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(17),
                              ),
                              child: Text(
                                'Morning',
                                style: TextStyle(
                                  color:
                                      _isMorning ? Colors.white : Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => setState(() => _isMorning = false),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: !_isMorning
                                    ? Colors.black
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(17),
                              ),
                              child: Text(
                                'Evening',
                                style: TextStyle(
                                  color:
                                      !_isMorning ? Colors.white : Colors.black,
                                  fontSize: 12,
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
                const SizedBox(height: 12),

                // Ritual Steps Card
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFF333333)),
                  ),
                  child: Column(
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 10,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            _isMorning ? '0 of 4 complete' : '1 of 4 complete',
                            style: const TextStyle(
                              color: Color(0xFF9E9E9E),
                              fontSize: 12,
                            ),
                          ),
                          Row(
                            children: List.generate(4, (i) {
                              final filled = !_isMorning && i == 3;
                              return Container(
                                width: 20,
                                height: 4,
                                margin: EdgeInsets.only(left: i == 0 ? 0 : 4),
                                decoration: BoxDecoration(
                                  color: filled
                                      ? Colors.white
                                      : const Color(0xFF555555),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      if (_isMorning) ...[
                        _buildRitualStep(
                          icon: Icons.nightlight_outlined,
                          title: "Log last night's sleep",
                          subtitle: 'Hours & quality',
                          showStart: true,
                          isLast: false,
                          onTap: () => SleepLogModal.show(context),
                        ),
                        _buildRitualStep(
                          icon: Icons.sentiment_satisfied_rounded,
                          title: 'Morning mood',
                          subtitle: 'How did you wake up?',
                          showStart: false,
                          isLast: false,
                          onTap: _showReflection,
                        ),
                        _buildRitualStep(
                          icon: Icons.air_rounded,
                          title: 'Coherent breathing',
                          subtitle: '3 min · energise',
                          showStart: false,
                          isLast: false,
                          onTap: () => context.push('/recover/breathing'),
                        ),
                        _buildRitualStep(
                          icon: Icons.wb_sunny_outlined,
                          title: 'Morning Clarity',
                          subtitle: '5 min · set an intention',
                          showStart: false,
                          isLast: true,
                          onTap: () => context.push(
                            '/recover/meditation?category=Morning&title=Morning%20Clarity&minutes=5',
                          ),
                        ),
                      ] else ...[
                        _buildRitualStep(
                          icon: Icons.sentiment_satisfied_rounded,
                          title: 'Evening mood',
                          subtitle: 'How was your day?',
                          showStart: true,
                          isLast: false,
                          onTap: _showReflection,
                        ),
                        _buildRitualStep(
                          icon: Icons.spa_outlined,
                          title: 'Gratitude Close',
                          subtitle: '5 min · reflect',
                          showStart: false,
                          isLast: false,
                          onTap: () => context.push(
                            '/recover/meditation?category=Evening&title=Gratitude%20Close&minutes=5',
                          ),
                        ),
                        _buildRitualStep(
                          icon: Icons.air_rounded,
                          title: '4 · 7 · 8 breathing',
                          subtitle: '4 min · slow the heart',
                          showStart: false,
                          isLast: false,
                          onTap: () => context.push('/recover/breathing'),
                        ),
                        _buildRitualStep(
                          icon: Icons.check,
                          title: 'Rainy night soundscape',
                          subtitle: 'Fades out after 30 min',
                          showStart: false,
                          isCompleted: true,
                          isLast: true,
                          onTap: () => setState(() => _activeSound = 'Rain'),
                        ),
                      ],
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 22),

              // Check-in Section
              const Text(
                'Check-in',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),

              // How are you feeling Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF333333)),
                ),
                child: Column(
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 10,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Text(
                          'How are you feeling?',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextButton(
                            onPressed: _showReflection,
                            child: const Text('Add note')),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildMoodOption(
                          0,
                          'Awful',
                          Icons.sentiment_very_dissatisfied_rounded,
                        ),
                        _buildMoodOption(
                          1,
                          'Low',
                          Icons.sentiment_dissatisfied_rounded,
                        ),
                        _buildMoodOption(
                          2,
                          'Okay',
                          Icons.sentiment_neutral_rounded,
                        ),
                        _buildMoodOption(
                          3,
                          'Good',
                          Icons.sentiment_satisfied_rounded,
                        ),
                        _buildMoodOption(
                          4,
                          'Great',
                          Icons.sentiment_very_satisfied_rounded,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Sleep Check-in Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF333333)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const AppIcon(
                            Icons.nightlight_outlined,
                            color: Colors.black,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Sleep',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                '23:20 – 06:15 · quality 3/5',
                                style: TextStyle(
                                  color: Color(0xFF9E9E9E),
                                  fontSize: 11.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Text(
                          '6.9h',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: const LinearProgressIndicator(
                        value: 6.9 / 8.0,
                        minHeight: 5,
                        backgroundColor: Color(0xFF383838),
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '0h',
                          style: TextStyle(
                            color: Color(0xFF8E8E8E),
                            fontSize: 11,
                          ),
                        ),
                        Text(
                          'Goal 8h',
                          style: TextStyle(
                            color: Color(0xFF8E8E8E),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    GestureDetector(
                      onTap: () => SleepLogModal.show(context),
                      child: Container(
                        width: double.infinity,
                        height: 46,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppIcon(Icons.add, color: Colors.black, size: 18),
                            SizedBox(width: 6),
                            Flexible(
                                child: Text(
                              'Add sleep hours',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                              ),
                            )),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              if (_isLocked)
                const RecoverLockedSection()
              else ...[
                const SizedBox(height: 22),

                // Breathing exercises
                const Text(
                  'Breathing exercises',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildBreathingCard(
                        title: 'Box Breathing',
                        subtitle: 'Focus & calm under\npressure',
                        pattern: '4 – 4 – 4 – 4 sec',
                      ),
                      const SizedBox(width: 10),
                      _buildBreathingCard(
                        title: '4 · 7 · 8',
                        subtitle: 'Fall asleep faster\n',
                        pattern: '4 – 7 – 8 sec',
                      ),
                      const SizedBox(width: 10),
                      _buildBreathingCard(
                        title: 'Coherent',
                        subtitle: 'Balance heart rate\nvariability',
                        pattern: '5 – 5 sec',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                // Meditation Section
                Wrap(
                  spacing: 8,
                  runSpacing: 10,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Meditation',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => context.push(
                        '/recover/meditation?category=Focus&title=Focus%20Reset&minutes=3',
                      ),
                      child: const Text(
                        'Silent timer',
                        style: TextStyle(
                          color: Color(0xFF9E9E9E),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFF333333)),
                  ),
                  child: Column(
                    children: [
                      _buildMeditationRow(
                        icon: Icons.wb_sunny_outlined,
                        title: 'Morning Clarity',
                        subtitle: 'Morning · 5 min',
                        category: 'Focus',
                        minutes: 5,
                        showDivider: true,
                      ),
                      _buildMeditationRow(
                        icon: Icons.spa_outlined,
                        title: 'Body Scan',
                        subtitle: 'Recovery · 10 min',
                        category: 'Focus',
                        minutes: 10,
                        showDivider: true,
                      ),
                      _buildMeditationRow(
                        icon: Icons.spa_outlined,
                        title: 'Anxiety Release',
                        subtitle: 'Stress · 7 min',
                        category: 'Stress',
                        minutes: 7,
                        showDivider: true,
                      ),
                      _buildMeditationRow(
                        icon: Icons.nightlight_outlined,
                        title: 'Deep Sleep Drift',
                        subtitle: 'Sleep · 15 min',
                        category: 'Sleep',
                        minutes: 15,
                        showDivider: true,
                      ),
                      _buildMeditationRow(
                        icon: Icons.nightlight_outlined,
                        title: 'Gratitude Close',
                        subtitle: 'Evening · 5 min',
                        category: 'Focus',
                        minutes: 5,
                        showDivider: true,
                      ),
                      _buildMeditationRow(
                        icon: Icons.spa_outlined,
                        title: 'Focus Reset',
                        subtitle: 'Focus · 3 min',
                        category: 'Focus',
                        minutes: 3,
                        showDivider: false,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                // Relax sounds Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                        child: Text(
                      'Relax sounds',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    )),
                    if (_activeSound != null)
                      GestureDetector(
                        onTap: () => setState(() => _activeSound = null),
                        child: const Text(
                          'Stop all',
                          style: TextStyle(
                            color: Color(0xFF9E9E9E),
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _buildSoundTile('Rain', Icons.thunderstorm_outlined),
                    const SizedBox(width: 8),
                    _buildSoundTile('Ocean', Icons.waves_rounded),
                    const SizedBox(width: 8),
                    _buildSoundTile(
                      'Fireplace',
                      Icons.local_fire_department_outlined,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildSoundTile('Forest Wind', Icons.eco_outlined),
                    const SizedBox(width: 8),
                    _buildSoundTile('White Noise', Icons.water_drop_outlined),
                    const SizedBox(width: 8),
                    _buildSoundTile('Deep Drone', Icons.nightlight_outlined),
                  ],
                ),

                // Active Soundscape Mixer Card (matches 2219:18114)
                if (_activeSound != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF222222),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFF333333)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              _activeSound!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              child: Container(
                                height: 4,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0A0A0A),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        const Divider(color: Color(0xFF333333), height: 1),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 8,
                          runSpacing: 10,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            const Text(
                              'Stops in 14:47',
                              style: TextStyle(
                                color: Color(0xFF9E9E9E),
                                fontSize: 12,
                              ),
                            ),
                            Row(
                              children: ['15m', '30m', '60m'].map((t) {
                                final isSel = _selectedTimerPill == t;
                                return GestureDetector(
                                  onTap: () =>
                                      setState(() => _selectedTimerPill = t),
                                  child: Container(
                                    margin: const EdgeInsets.only(left: 6),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                      border: isSel
                                          ? Border.all(
                                              color: Colors.white,
                                              width: 1,
                                            )
                                          : null,
                                    ),
                                    child: Text(
                                      t,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 22),

                // Your week Section (Sleep | Mood | Mindful)
                Wrap(
                  spacing: 8,
                  runSpacing: 10,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'Your week',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Container(
                      constraints: const BoxConstraints(minHeight: 36),
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Wrap(
                        children: ['Sleep', 'Mood', 'Mindful'].map((tab) {
                          final selected = _selectedWeekTab == tab;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedWeekTab = tab),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? Colors.black
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(17),
                              ),
                              child: Text(
                                tab,
                                style: TextStyle(
                                  color: selected ? Colors.white : Colors.black,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildWeekChartCard(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRitualStep({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool showStart,
    required bool isLast,
    bool isCompleted = false,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: isCompleted ? Colors.white : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color:
                          isCompleted ? Colors.white : const Color(0xFF666666),
                    ),
                  ),
                  child: AppIcon(
                    icon,
                    color: isCompleted ? Colors.black : const Color(0xFFB0B0B0),
                    size: 14,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: const Color(0xFF444444),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : 18),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            subtitle,
                            style: const TextStyle(
                              color: Color(0xFF8E8E8E),
                              fontSize: 11.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (showStart)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'Start',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodOption(int index, String label, IconData icon) {
    final selected = _selectedMoodIndex == index;
    return Expanded(
        child: GestureDetector(
      onTap: () => setState(() => _selectedMoodIndex = index),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: selected ? Colors.white : Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? Colors.white : const Color(0xFF666666),
              ),
            ),
            child: AppIcon(
              icon,
              color: selected ? Colors.black : Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF9E9E9E),
              fontSize: 11,
            ),
          ),
        ],
      ),
    ));
  }

  Widget _buildBreathingCard({
    required String title,
    required String subtitle,
    required String pattern,
  }) {
    return GestureDetector(
      onTap: () => context.push('/recover/breathing'),
      child: Container(
        width: 156,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF222222),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFF333333)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF555555)),
              ),
              alignment: Alignment.center,
              child: Container(
                width: 14,
                height: 14,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                color: Color(0xFF8E8E8E),
                fontSize: 11,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              pattern,
              style: const TextStyle(
                color: Color(0xFF666666),
                fontSize: 10.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMeditationRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required String category,
    required int minutes,
    required bool showDivider,
  }) {
    return GestureDetector(
      onTap: () => context.push(
        '/recover/meditation?category=$category&title=${Uri.encodeComponent(title)}&minutes=$minutes',
      ),
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AppIcon(icon, color: Colors.black, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Color(0xFF8E8E8E),
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 34,
                  height: 34,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const AppIcon(
                    Icons.play_arrow_outlined,
                    color: Colors.black,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
          if (showDivider)
            const Divider(
              color: Color(0xFF333333),
              height: 1,
              indent: 14,
              endIndent: 14,
            ),
        ],
      ),
    );
  }

  Widget _buildSoundTile(String label, IconData icon) {
    final active = _activeSound == label;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _activeSound = active ? null : label;
          });
        },
        child: Container(
          constraints: const BoxConstraints(minHeight: 68),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: active ? Colors.white : const Color(0xFF222222),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: active ? Colors.white : const Color(0xFF333333),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppIcon(
                icon,
                color: active ? Colors.black : const Color(0xFF9E9E9E),
                size: 18,
              ),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: active ? Colors.black : const Color(0xFF9E9E9E),
                  fontSize: 11.5,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeekChartCard() {
    const days = ['T', 'F', 'S', 'S', 'M', 'T', 'W'];

    if (_selectedWeekTab == 'Mood') {
      // Matches 2219:17275
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF222222),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF333333)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Okay',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'average mood',
              style: TextStyle(
                color: Color(0xFF8E8E8E),
                fontSize: 11.5,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(7, (i) {
                return Expanded(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 54,
                        child: i < 3
                            ? Align(
                                alignment: Alignment.bottomCenter,
                                child: Container(
                                  height: 3,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                  ),
                                  color: const Color(0xFF555555),
                                ),
                              )
                            : Align(
                                alignment: i == 5
                                    ? Alignment.topCenter
                                    : i == 6
                                        ? Alignment.bottomCenter
                                        : Alignment.center,
                                child: AppIcon(
                                  i == 6
                                      ? Icons.sentiment_dissatisfied_rounded
                                      : Icons.sentiment_neutral_rounded,
                                  color: const Color(0xFF8E8E8E),
                                  size: 16,
                                ),
                              ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        days[i],
                        style: TextStyle(
                          color:
                              i == 6 ? Colors.white : const Color(0xFF8E8E8E),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ],
        ),
      );
    }

    if (_selectedWeekTab == 'Mindful') {
      // Matches 2219:17704
      final heights = [3.0, 3.0, 3.0, 3.0, 36.0, 14.0, 3.0];
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF222222),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF333333)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '15 min',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'mindful this week',
              style: TextStyle(
                color: Color(0xFF8E8E8E),
                fontSize: 11.5,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(7, (i) {
                return Expanded(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 54,
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            height: heights[i],
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            decoration: BoxDecoration(
                              color: i == 6
                                  ? Colors.white
                                  : const Color(0xFF555555),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        days[i],
                        style: TextStyle(
                          color:
                              i == 6 ? Colors.white : const Color(0xFF8E8E8E),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ],
        ),
      );
    }

    // Default: Sleep (matches 2219:16865)
    final sleepHeights = [42.0, 48.0, 38.0, 52.0, 50.0, 44.0, 3.0];
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF333333)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '7.0h',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'average sleep · goal 8h',
            style: TextStyle(
              color: Color(0xFF8E8E8E),
              fontSize: 11.5,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(7, (i) {
              return Expanded(
                child: Column(
                  children: [
                    SizedBox(
                      height: 54,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          height: sleepHeights[i],
                          margin: const EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                            color:
                                i == 6 ? Colors.white : const Color(0xFF555555),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      days[i],
                      style: TextStyle(
                        color: i == 6 ? Colors.white : const Color(0xFF8E8E8E),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _RecoverMiniMetric extends StatelessWidget {
  final String label;
  final String value;

  const _RecoverMiniMetric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF8E8E8E),
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _RecoveryGoldRingPainter extends CustomPainter {
  final double progress;

  _RecoveryGoldRingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 8) / 2;

    final trackPaint = Paint()
      ..color = const Color(0xFF3A3A3A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;

    canvas.drawCircle(center, radius, trackPaint);

    final arcPaint = Paint()
      ..color = const Color(0xFFD5B263)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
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
  bool shouldRepaint(covariant _RecoveryGoldRingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
