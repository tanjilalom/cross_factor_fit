import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Matches Figma "Recovery locked" (node 2219:15028) 1:1.
class RecoverLockedSection extends StatelessWidget {
  const RecoverLockedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 28),
        // Locked Feature 1: Recovery & readiness
        _buildLockedBadge(Icons.monitor_heart_outlined),
        const SizedBox(height: 14),
        const Text(
          'Locked feature',
          style: TextStyle(
            color: Color(0xFFD0D0D0),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Recovery & readiness',
          style: TextStyle(
            fontFamily: 'BarlowCondensed_700',
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 8),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Know when to push and when to recover,\nevery morning.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFD0D0D0),
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFF333333)),
          ),
          child: const Column(
            children: [
              _RecoverLockedBullet(
                'Daily readiness score from sleep,\nsoreness & mood',
              ),
              SizedBox(height: 14),
              _RecoverLockedBullet('Personalised recovery tips'),
              SizedBox(height: 14),
              _RecoverLockedBullet('Trend history for every check-in'),
            ],
          ),
        ),
        const SizedBox(height: 36),

        // Locked Feature 2: Calm breathing
        _buildLockedBadge(Icons.air_rounded),
        const SizedBox(height: 14),
        const Text(
          'Locked feature',
          style: TextStyle(
            color: Color(0xFFD0D0D0),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Calm breathing',
          style: TextStyle(
            fontFamily: 'BarlowCondensed_700',
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 8),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Guided breathing to recover faster and sleep\nbetter.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFD0D0D0),
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFF333333)),
          ),
          child: const Column(
            children: [
              _RecoverLockedBullet('Box, 4-7-8 and coherent\nbreathing'),
              SizedBox(height: 14),
              _RecoverLockedBullet('Animated pacer with guided cues'),
              SizedBox(height: 14),
              _RecoverLockedBullet('Pre-sleep wind-down sessions'),
            ],
          ),
        ),
        const SizedBox(height: 28),

        // Buy Premium Button
        GestureDetector(
          onTap: () => context.push('/subscription'),
          child: Container(
            width: double.infinity,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: const Text(
              'Buy Premium',
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLockedBadge(IconData icon) {
    return SizedBox(
      width: 96,
      height: 96,
      child: Stack(
        children: [
          Container(
            width: 86,
            height: 86,
            decoration: BoxDecoration(
              color: const Color(0xFF222222),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFF3A3A3A)),
            ),
            alignment: Alignment.center,
            child: AppIcon(
              icon,
              color: Colors.white,
              size: 36,
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const AppIcon(
                Icons.lock_outline_rounded,
                color: Colors.black,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecoverLockedBullet extends StatelessWidget {
  final String text;

  const _RecoverLockedBullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: const AppIcon(
            Icons.check,
            color: Colors.black,
            size: 14,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              height: 1.35,
            ),
          ),
        ),
      ],
    );
  }
}
