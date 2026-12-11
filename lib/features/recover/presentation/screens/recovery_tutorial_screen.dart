import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/session_layout.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Matches Figma "Tutorial" Steps 1–5 (nodes 2219:18543, 2219:18572, 2219:18603, 2219:18634, 2219:18665) 1:1.
class RecoveryTutorialScreen extends StatefulWidget {
  const RecoveryTutorialScreen({super.key});

  @override
  State<RecoveryTutorialScreen> createState() => _RecoveryTutorialScreenState();
}

class _RecoveryTutorialScreenState extends State<RecoveryTutorialScreen> {
  int _step = 0;

  static const List<Map<String, dynamic>> _steps = [
    {
      'stepLabel': 'Step 1 of 5',
      'title': 'Start and end each day\nwith intention',
      'subtitle':
          'Follow the Morning and Evening ritual. Steps tick off automatically as you complete them.',
      'icon': Icons.wb_sunny_outlined,
    },
    {
      'stepLabel': 'Step 2 of 5',
      'title': 'Breathe with the circle',
      'subtitle':
          'Expand as the circle grows, release as it shrinks. Four science-backed patterns for focus, calm and sleep.',
      'icon': Icons.air_rounded,
    },
    {
      'stepLabel': 'Step 3 of 5',
      'title': 'Guided & silent meditation',
      'subtitle':
          'Follow gentle prompts or set a silent timer with interval bells.',
      'icon': Icons.spa_outlined,
    },
    {
      'stepLabel': 'Step 4 of 5',
      'title': 'Layer your soundscape',
      'subtitle':
          'Mix rain, ocean, fire and more. Set a sleep timer to fade out.',
      'icon': Icons.graphic_eq_rounded,
    },
    {
      'stepLabel': 'Step 5 of 5',
      'title': 'Track what matters',
      'subtitle':
          'Log sleep hours and mood manually. Your recovery score updates instantly.',
      'icon': Icons.bar_chart_rounded,
    },
  ];

  void _next() {
    if (_step < _steps.length - 1) {
      setState(() => _step++);
    } else {
      _close();
    }
  }

  void _close() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/recover');
    }
  }

  void _prev() {
    if (_step > 0) {
      setState(() => _step--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = _steps[_step];
    return SessionLayout(children: [
      // Top Bar: 5 progress dots + Skip
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: List.generate(_steps.length, (i) {
              final active = i == _step;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 6),
                width: active ? 24 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(3),
                ),
              );
            }),
          ),
          GestureDetector(
            onTap: _close,
            child: const Text(
              'Skip',
              style: TextStyle(
                color: Color(0xFF9E9E9E),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),

      const Spacer(flex: 2),

      // Center Concentric Circles + Icon
      Center(
        child: SizedBox(
          width: 244,
          height: 244,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 244,
                height: 244,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF4A4A4A),
                    width: 1,
                  ),
                ),
              ),
              Container(
                width: 174,
                height: 174,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF4A4A4A),
                    width: 1,
                  ),
                ),
              ),
              Container(
                width: 106,
                height: 106,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: AppIcon(
                  current['icon'] as IconData,
                  color: Colors.black,
                  size: 38,
                ),
              ),
            ],
          ),
        ),
      ),

      const Spacer(flex: 2),

      // Step X of 5
      Text(
        current['stepLabel'] as String,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
      ),
      const SizedBox(height: 14),

      // Title
      Text(
        current['title'] as String,
        style: const TextStyle(
          fontFamily: 'BarlowCondensed_700',
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.w700,
          height: 34 / 28,
          letterSpacing: 0,
        ),
      ),
      const SizedBox(height: 14),

      // Subtitle
      Text(
        current['subtitle'] as String,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          height: 1.45,
        ),
      ),

      const Spacer(flex: 2),

      // Bottom Navigation Row
      Row(
        children: [
          if (_step > 0) ...[
            GestureDetector(
              onTap: _prev,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF444444),
                    width: 1,
                  ),
                ),
                child: const AppIcon(
                  Icons.chevron_left,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
            const SizedBox(width: 16),
          ],
          Expanded(
            child: GestureDetector(
              onTap: _next,
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Continue',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ]);
  }
}
