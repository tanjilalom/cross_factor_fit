import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/profile_sub_screen_header.dart';

/// Matches Figma "Assessment" (Goals & Milestones - node 2221:22872) 1:1.
class ProfileGoalsScreen extends StatefulWidget {
  const ProfileGoalsScreen({super.key});

  @override
  State<ProfileGoalsScreen> createState() => _ProfileGoalsScreenState();
}

class _ProfileGoalsScreenState extends State<ProfileGoalsScreen> {
  int _targetLb = 160;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        illustration: true,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ProfileSubScreenHeader(title: 'Goals'),
                    const SizedBox(height: 12),

                    // Progress 40% Card
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xFF222222),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFF383838)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Progress',
                            style: TextStyle(
                              color: Color(0xFFD0D0D0),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 8,
                            runSpacing: 10,
                            alignment: WrapAlignment.spaceBetween,
                            children: [
                              const Text(
                                '40%',
                                style: TextStyle(
                                  fontFamily: 'BarlowCondensed_700',
                                  color: Colors.white,
                                  fontSize: 40,
                                  fontWeight: FontWeight.w700,
                                  height: 1.0,
                                ),
                              ),
                              Text(
                                '180 → $_targetLb lb',
                                style: const TextStyle(
                                  color: Color(0xFFD0D0D0),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: const LinearProgressIndicator(
                              value: 0.40,
                              minHeight: 8,
                              backgroundColor: Color(0xFF0A0A0A),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 10,
                            alignment: WrapAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Start 180',
                                style: TextStyle(
                                  color: Color(0xFFD0D0D0),
                                  fontSize: 12,
                                ),
                              ),
                              const Text(
                                'Now 172',
                                style: TextStyle(
                                  color: Color(0xFFD0D0D0),
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                'Goal $_targetLb',
                                style: const TextStyle(
                                  color: Color(0xFFD0D0D0),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),

                    const Text(
                      "Choose a realistic goal weight. We'll pace your plan\nsafely.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Target Weight Stepper Card
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 24,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF222222),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFF383838)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () => setState(() => _targetLb--),
                            child: Container(
                              width: 52,
                              height: 52,
                              decoration: const BoxDecoration(
                                color: Colors.black,
                                shape: BoxShape.circle,
                              ),
                              child: const AppIcon(
                                Icons.remove,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                          ),
                          Flexible(
                              child: Column(
                            children: [
                              Text(
                                '$_targetLb',
                                style: const TextStyle(
                                  fontFamily: 'BarlowCondensed_700',
                                  color: Colors.white,
                                  fontSize: 40,
                                  fontWeight: FontWeight.w700,
                                  height: 1.0,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'target lb',
                                style: TextStyle(
                                  color: Color(0xFFD0D0D0),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          )),
                          GestureDetector(
                            onTap: () => setState(() => _targetLb++),
                            child: Container(
                              width: 52,
                              height: 52,
                              decoration: const BoxDecoration(
                                color: Colors.black,
                                shape: BoxShape.circle,
                              ),
                              child: const AppIcon(
                                Icons.add,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Preset Pills: 150 lb, 160 lb, 170 lb
                    Row(
                      children: [150, 160, 170].map((val) {
                        final selected = _targetLb == val;
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: val == 170 ? 0 : 10,
                            ),
                            child: GestureDetector(
                              onTap: () => setState(() => _targetLb = val),
                              child: Container(
                                height: 48,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? Colors.white
                                      : const Color(0xFF222222),
                                  borderRadius:
                                      BorderRadius.circular(selected ? 24 : 12),
                                  border: Border.all(
                                    color: selected
                                        ? Colors.white
                                        : const Color(0xFF383838),
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '$val lb',
                                  style: TextStyle(
                                    color:
                                        selected ? Colors.black : Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 26),

                    const Padding(
                      padding: EdgeInsets.only(left: 4),
                      child: Text(
                        'Milestones',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF222222),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFF383838)),
                      ),
                      child: Column(
                        children: [
                          _buildMilestoneRow('First 1 lb', checked: true),
                          const Divider(
                            color: Color(0xFF333333),
                            height: 1,
                            indent: 18,
                            endIndent: 18,
                          ),
                          _buildMilestoneRow('5 lb', checked: true),
                          const Divider(
                            color: Color(0xFF333333),
                            height: 1,
                            indent: 18,
                            endIndent: 18,
                          ),
                          _buildMilestoneRow('10 lb',
                              trailingText: '2 lb left'),
                          const Divider(
                            color: Color(0xFF333333),
                            height: 1,
                            indent: 18,
                            endIndent: 18,
                          ),
                          _buildMilestoneRow(
                            'Goal',
                            trailingText: '12 lb left',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Save button
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
              child: GestureDetector(
                onTap: () =>
                    context.canPop() ? context.pop() : context.go('/profile'),
                child: Container(
                  width: double.infinity,
                  height: 54,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Save',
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
      ),
    );
  }

  Widget _buildMilestoneRow(
    String label, {
    bool checked = false,
    String? trailingText,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
              child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          )),
          if (checked)
            const AppIcon(Icons.check, color: Colors.white, size: 18)
          else if (trailingText != null)
            Text(
              trailingText,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
              ),
            ),
        ],
      ),
    );
  }
}
