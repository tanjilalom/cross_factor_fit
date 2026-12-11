import '../../../../core/widgets/app_icon.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/profile_details.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/profile_sub_screen_header.dart';

/// Matches Figma "Assessment" (Profile Edit Overview - node 2221:22271) 1:1.
class ProfileEditOverviewScreen extends ConsumerWidget {
  const ProfileEditOverviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileDetailsProvider);
    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        illustration: true,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
              figmaHorizontalInset(context), 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ProfileSubScreenHeader(title: 'Profile Edit'),
              const SizedBox(height: 24),

              // Avatar + Name + Email + Free pill
              Center(
                child: Column(
                  children: [
                    SizedBox(
                      width: 118,
                      height: 118,
                      child: Stack(
                        children: [
                          ClipOval(
                            child: Image.asset(
                              'assets/images/figma/img_45c1daf20aec.png',
                              width: 118,
                              height: 118,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            right: 2,
                            bottom: 2,
                            child: Container(
                              width: 34,
                              height: 34,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const AppIcon(
                                Icons.camera_alt_outlined,
                                color: Colors.black,
                                size: 17,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      profile.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      alignment: WrapAlignment.center,
                      runSpacing: 8,
                      children: [
                        Text(
                          profile.email,
                          style: const TextStyle(
                            color: Color(0xFFD0D0D0),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFF4A7C59),
                            ),
                          ),
                          child: const Text(
                            'Free',
                            style: TextStyle(
                              color: Color(0xFFB0C4DE),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 3 Stat Cards
              Row(
                children: [
                  Expanded(
                    child: _ProfileStatBox(
                        value: profile.weightPounds.toStringAsFixed(0),
                        label: 'lb now'),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: _ProfileStatBox(value: '8', label: 'lb lost'),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: _ProfileStatBox(value: '12', label: 'lb to go'),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // Details + Edit
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Details',
                    style: TextStyle(
                      color: Color(0xFF8E8E8E),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => context.push('/profile/edit-form'),
                    child: const Row(
                      children: [
                        AppIcon(
                          Icons.edit_outlined,
                          color: Colors.white,
                          size: 16,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Edit',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Details Card
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFF333333)),
                ),
                child: Column(
                  children: [
                    _buildDetailRow(
                      context,
                      label: 'Name',
                      value: profile.name,
                      showDivider: true,
                    ),
                    _buildDetailRow(
                      context,
                      label: 'Age',
                      value: '${profile.age} yrs',
                      showDivider: true,
                    ),
                    _buildDetailRow(
                      context,
                      label: 'Height',
                      value:
                          '${profile.heightInches ~/ 12} ft ${profile.heightInches % 12} in',
                      showDivider: true,
                    ),
                    _buildDetailRow(
                      context,
                      label: 'Sex',
                      value: profile.gender,
                      showDivider: false,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required String label,
    required String value,
    required bool showDivider,
  }) {
    return GestureDetector(
      onTap: () => context.push('/profile/edit-form'),
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: Row(
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                    child: Text(
                  value,
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    color: Color(0xFFD0D0D0),
                    fontSize: 14,
                  ),
                )),
                const SizedBox(width: 10),
                const AppIcon(
                  Icons.chevron_right,
                  color: Color(0xFFD0D0D0),
                  size: 18,
                ),
              ],
            ),
          ),
          if (showDivider)
            const Divider(
              color: Color(0xFF333333),
              height: 1,
              indent: 18,
              endIndent: 18,
            ),
        ],
      ),
    );
  }
}

class _ProfileStatBox extends StatelessWidget {
  final String value;
  final String label;

  const _ProfileStatBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF383838)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFD0D0D0),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
