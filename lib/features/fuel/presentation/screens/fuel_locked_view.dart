import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Matches Figma "Food locked" (node 2219:15416) 1:1.
/// Renders the locked sections ("Meal choose" and "Food log") + "Buy Premium" CTA.
class FuelLockedSection extends StatelessWidget {
  const FuelLockedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 24),
        // Locked Feature 1: Meal choose
        _buildLockedBadge(Icons.restaurant_rounded),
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
          'Meal choose',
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
            'Daily meal plans that fit your calories and\ntaste.',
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
              _LockedBulletRow('Breakfast, lunch & dinner picks'),
              SizedBox(height: 14),
              _LockedBulletRow('Matches diet, religion & allergies'),
              SizedBox(height: 14),
              _LockedBulletRow('Swap any meal in one tap'),
            ],
          ),
        ),
        const SizedBox(height: 36),

        // Locked Feature 2: Food log
        _buildLockedBadge(Icons.edit_note_rounded),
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
          'Food log',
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
            'Track every bite against your daily target.',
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
              _LockedBulletRow('Quick-add foods and calories'),
              SizedBox(height: 14),
              _LockedBulletRow('Live calories remaining'),
              SizedBox(height: 14),
              _LockedBulletRow('Daily macro breakdown'),
              SizedBox(height: 14),
              _LockedBulletRow('Scan and add food auto calculate\nkal'),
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

class _LockedBulletRow extends StatelessWidget {
  final String text;

  const _LockedBulletRow(this.text);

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
