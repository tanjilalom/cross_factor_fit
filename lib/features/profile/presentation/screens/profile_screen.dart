import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_top_header.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/profile_details.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/confirm_deletion_modal.dart';
import '../widgets/rate_app_modal.dart';

/// Matches Figma "Profile" (node 2221:22019) 1:1.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileDetailsProvider);
    final macros = ref.watch(macroTargetsProvider);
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
              const AppTopHeader(
                  title: 'Profile',
                  streakCount: 12,
                  showNotificationIcon: false),
              const SizedBox(height: 30),

              // User Card -> Profile Edit Overview
              GestureDetector(
                onTap: () => context.push('/profile/edit'),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFF383838)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: const Color(0xFF303030),
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFF4A4A4A)),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          '🦊',
                          style: TextStyle(fontSize: 28),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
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
                                  profile.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    height: 26 / 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: const Color(0xFFD4756F),
                                    ),
                                  ),
                                  child: const Text(
                                    'Free',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              profile.email,
                              style: const TextStyle(
                                color: Color(0xFFB0B0B0),
                                fontSize: 13,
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
              const SizedBox(height: 14),

              // Unlock your full plan Premium Banner
              GestureDetector(
                onTap: () => context.push('/subscription'),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFE6E6E6),
                        Color(0xFFC2C2C2),
                        Color(0xFFF2F2F2),
                        Color(0xFFB5B5B5),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppIcon(
                              Icons.workspace_premium_outlined,
                              color: Colors.black,
                              size: 16,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Premium',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Unlock your full plan',
                        style: TextStyle(
                          fontFamily: 'BarlowCondensed_700',
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Personal coaching, 200+ workouts, and\ndetailed health reports.',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 13.5,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Your plan + Edit >
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Your plan',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => context.push('/profile/goals'),
                      child: const Row(
                        children: [
                          Text(
                            'Edit',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.5,
                            ),
                          ),
                          SizedBox(width: 2),
                          AppIcon(
                            Icons.chevron_right,
                            color: Colors.white,
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFF383838)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => context.push('/profile/log-weight'),
                        child: Container(
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Log weight',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => context.push('/profile/goals'),
                        child: Container(
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Goals',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Nutrition Section
              const Padding(
                padding: EdgeInsets.only(left: 4),
                child: Text(
                  'Nutrition',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFF383838)),
                ),
                child: Column(
                  children: [
                    _buildSettingsRow(
                      context,
                      icon: Icons.pie_chart_outline_rounded,
                      title: 'Macro targets',
                      trailing: macros.map((value) => '$value%').join(', '),
                      route: '/profile/macro-targets',
                      showDivider: true,
                    ),
                    _buildSettingsRow(
                      context,
                      icon: Icons.apple_rounded,
                      title: 'Diet preference',
                      trailing: 'Balanced',
                      route: '/profile/diet-preference',
                      showDivider: true,
                    ),
                    _buildSettingsRow(
                      context,
                      icon: Icons.medical_services_outlined,
                      title: 'Medical restrictions',
                      trailing: 'None',
                      route: '/profile/medical-restrictions',
                      showDivider: true,
                    ),
                    _buildSettingsRow(
                      context,
                      icon: Icons.verified_user_outlined,
                      title: 'Religion & allergies',
                      trailing: 'None',
                      route: '/profile/religion-allergies',
                      showDivider: true,
                    ),
                    _buildSettingsRow(
                      context,
                      icon: Icons.block_rounded,
                      title: 'Dislikes',
                      trailing: 'None',
                      route: '/profile/dislikes',
                      showDivider: true,
                    ),
                    _buildSettingsRow(
                      context,
                      icon: Icons.thumb_up_alt_outlined,
                      title: 'Favorite cuisines',
                      trailing: 'None',
                      route: '/profile/favorite-cuisines',
                      showDivider: true,
                    ),
                    _buildSettingsRow(
                      context,
                      icon: Icons.soup_kitchen_outlined,
                      title: 'Cooking skills',
                      trailing: 'Novice',
                      route: '/profile/cooking-skills',
                      showDivider: false,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // General Section
              const Padding(
                padding: EdgeInsets.only(left: 4),
                child: Text(
                  'General',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFF383838)),
                ),
                child: Column(
                  children: [
                    _buildSettingsRow(
                      context,
                      icon: Icons.language_rounded,
                      title: 'Language',
                      trailing: 'English',
                      route: '/profile/language',
                      showDivider: true,
                    ),
                    _buildSettingsRow(
                      context,
                      icon: Icons.key_outlined,
                      title: 'Change password',
                      route: '/profile/change-password',
                      showDivider: false,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Others Section
              const Padding(
                padding: EdgeInsets.only(left: 4),
                child: Text(
                  'Others',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFF383838)),
                ),
                child: _buildSettingsRow(
                  context,
                  icon: Icons.star_border_rounded,
                  title: 'Rate us',
                  onTap: () => RateAppModal.show(context),
                  showDivider: false,
                ),
              ),
              const SizedBox(height: 18),

              // Access Section
              const Padding(
                padding: EdgeInsets.only(left: 4),
                child: Text(
                  'Access',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFF383838)),
                ),
                child: Column(
                  children: [
                    _buildSettingsRow(
                      context,
                      icon: Icons.logout_rounded,
                      title: 'Sign out',
                      onTap: () => context.go('/login'),
                      showDivider: true,
                    ),
                    _buildSettingsRow(
                      context,
                      icon: Icons.delete_outline_rounded,
                      title: 'Delete account',
                      isDestructive: true,
                      onTap: () => ConfirmDeletionModal.show(context),
                      showDivider: false,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              const Center(
                child: Text(
                  'v3.9.0 (10635)',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsRow(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? trailing,
    String? route,
    VoidCallback? onTap,
    bool isDestructive = false,
    required bool showDivider,
  }) {
    return GestureDetector(
      onTap: onTap ?? (route != null ? () => context.push(route) : null),
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color:
                        isDestructive ? const Color(0xFFD4756F) : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AppIcon(
                    icon,
                    color: isDestructive ? Colors.white : Colors.black,
                    size: 19,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: isDestructive
                          ? const Color(0xFFD4756F)
                          : Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (trailing != null) ...[
                  Flexible(
                      child: Text(
                    trailing,
                    style: const TextStyle(
                      color: Color(0xFFD0D0D0),
                      fontSize: 13,
                    ),
                  )),
                  const SizedBox(width: 10),
                ],
                const AppIcon(
                  Icons.chevron_right,
                  color: Colors.white,
                  size: 18,
                ),
              ],
            ),
          ),
          if (showDivider)
            const Divider(
              color: Color(0xFF333333),
              height: 1,
              indent: 66,
              endIndent: 14,
            ),
        ],
      ),
    );
  }
}
