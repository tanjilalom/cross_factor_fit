import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';

import '../../../profile/presentation/widgets/profile_sub_screen_header.dart';

/// Matches Figma "Assessment" (Go Premium / Be smarter with us - node 2221:23099) 1:1.
class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  bool _isYearly = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
              figmaHorizontalInset(context), 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ProfileSubScreenHeader(title: 'Be smarter with us'),
              const SizedBox(height: 28),

              // Metallic Crown Badge + Go Premium Title
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFEAEAEA),
                            Color(0xFFBEBEBE),
                            Color(0xFFF5F5F5),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const AppIcon(
                        Icons.workspace_premium_outlined,
                        color: Colors.black,
                        size: 36,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Go Premium',
                      style: TextStyle(
                        fontFamily: 'BarlowCondensed_700',
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Everything you need, all smarter here.',
                      style: TextStyle(
                        color: Color(0xFFD0D0D0),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // 6 Feature Rows
              const _PremiumFeatureRow(
                icon: Icons.restaurant_rounded,
                title: 'Meal choose',
                subtitle: 'Personalized daily meal plans with recipes',
              ),
              const SizedBox(height: 16),
              const _PremiumFeatureRow(
                icon: Icons.edit_note_rounded,
                title: 'Food log',
                subtitle: 'Track every bite & macro by scanning your food',
              ),
              const SizedBox(height: 16),
              const _PremiumFeatureRow(
                icon: Icons.tune_rounded,
                title: 'Meal plan controls',
                subtitle: 'Schedule, priorities & more',
              ),
              const SizedBox(height: 16),
              const _PremiumFeatureRow(
                icon: Icons.monitor_heart_outlined,
                title: 'Readiness & calm breathing with\ninstructions',
                subtitle:
                    'Daily check-in and guided breath with relaxing\nsounds',
              ),
              const SizedBox(height: 16),
              const _PremiumFeatureRow(
                icon: Icons.mic_none_rounded,
                title: 'AI voice coach',
                subtitle: 'Workout picker, challenges & log',
              ),
              const SizedBox(height: 16),
              const _PremiumFeatureRow(
                icon: Icons.auto_awesome_outlined,
                title: 'Smart insights',
                subtitle: 'Weekly progress reports',
              ),
              const SizedBox(height: 28),

              // Yearly Metallic Card
              GestureDetector(
                onTap: () => setState(() => _isYearly = true),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 18,
                  ),
                  decoration: BoxDecoration(
                    gradient: _isYearly
                        ? const LinearGradient(
                            colors: [
                              Color(0xFFEAEAEA),
                              Color(0xFFC2C2C2),
                              Color(0xFFF4F4F4),
                              Color(0xFFB5B5B5),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: _isYearly ? null : const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _isYearly ? Colors.white : const Color(0xFF383838),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            children: [
                              Text(
                                'Yearly',
                                style: TextStyle(
                                  color:
                                      _isYearly ? Colors.black : Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  'Save 58%',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '\$39.99/yr',
                            style: TextStyle(
                              color: _isYearly
                                  ? Colors.black
                                  : const Color(0xFFD0D0D0),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      )),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: _isYearly ? Colors.white : Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _isYearly
                                ? Colors.white
                                : const Color(0xFF4A4A4A),
                          ),
                        ),
                        child: _isYearly
                            ? const AppIcon(
                                Icons.check,
                                color: Colors.black,
                                size: 16,
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Monthly Card
              GestureDetector(
                onTap: () => setState(() => _isYearly = false),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 18,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF383838)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Monthly',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            '\$7.99/mo',
                            style: TextStyle(
                              color: Color(0xFFD0D0D0),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: !_isYearly ? Colors.white : Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: !_isYearly
                                ? Colors.white
                                : const Color(0xFF4A4A4A),
                          ),
                        ),
                        child: !_isYearly
                            ? const AppIcon(
                                Icons.check,
                                color: Colors.black,
                                size: 16,
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PremiumFeatureRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _PremiumFeatureRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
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
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Color(0xFFD0D0D0),
                  fontSize: 12,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
