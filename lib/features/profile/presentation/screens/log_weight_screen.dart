import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/profile_sub_screen_header.dart';

/// Matches Figma "Assessment" (Log Weight - node 2221:22967) 1:1.
class LogWeightScreen extends StatefulWidget {
  const LogWeightScreen({super.key});

  @override
  State<LogWeightScreen> createState() => _LogWeightScreenState();
}

class _LogWeightScreenState extends State<LogWeightScreen> {
  int _weightLb = 172;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        illustration: true,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
                      figmaHorizontalInset(context), 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const ProfileSubScreenHeader(title: 'Log weight'),
                      const SizedBox(height: 16),

                      const Text(
                        'Today · Oct 17',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Weight Stepper Card
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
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
                              onTap: () => setState(() => _weightLb--),
                              child: Container(
                                width: 44,
                                height: 44,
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
                                    '$_weightLb',
                                    textAlign: TextAlign.center,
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
                                    'pounds',
                                    style: TextStyle(
                                      color: Color(0xFFD0D0D0),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => setState(() => _weightLb++),
                              child: Container(
                                width: 44,
                                height: 44,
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
                      const SizedBox(height: 12),

                      const Center(
                        child: Text(
                          'Same as last entry',
                          style: TextStyle(
                            color: Color(0xFFA5B8CC),
                            fontSize: 13.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // 4 Quick Adjust Pills: -2 lb, -1 lb, +1 lb, +2 lb
                      Row(
                        children: [-2, -1, 1, 2].map((delta) {
                          final label = delta > 0 ? '+$delta lb' : '$delta lb';
                          return Expanded(
                            child: Padding(
                              padding:
                                  EdgeInsets.only(right: delta == 2 ? 0 : 8),
                              child: GestureDetector(
                                onTap: () => setState(() => _weightLb += delta),
                                child: Container(
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF222222),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: const Color(0xFF333333)),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    label,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),

                      const Spacer(),

                      // Save Button
                      GestureDetector(
                        onTap: () => context.canPop()
                            ? context.pop()
                            : context.go('/profile'),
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
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
