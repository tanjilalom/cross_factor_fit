import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/profile_sub_screen_header.dart';

/// Matches Figma "Assessment" (Dislikes - node 2221:22659) 1:1.
class DislikesScreen extends StatefulWidget {
  const DislikesScreen({super.key});

  @override
  State<DislikesScreen> createState() => _DislikesScreenState();
}

class _DislikesScreenState extends State<DislikesScreen> {
  final Set<int> _selected = {0, 5};
  final TextEditingController _otherController = TextEditingController();

  static const List<String> _options = [
    'None',
    'Mushrooms',
    'Seafood',
    'Spicy food',
    'Onion',
    'Others',
  ];

  @override
  void dispose() {
    _otherController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              const ProfileSubScreenHeader(title: 'Dislikes'),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.only(bottom: 18),
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFF383838)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...List.generate(_options.length, (i) {
                      final isChecked = _selected.contains(i);
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (_selected.contains(i)) {
                              _selected.remove(i);
                            } else {
                              _selected.add(i);
                            }
                          });
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 20,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                      child: Text(
                                    _options[i],
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  )),
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: isChecked
                                          ? Colors.white
                                          : Colors.transparent,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: isChecked
                                            ? Colors.white
                                            : const Color(0xFF4A4A4A),
                                      ),
                                    ),
                                    child: isChecked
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
                            if (i < _options.length - 1)
                              const Divider(
                                color: Color(0xFF333333),
                                height: 1,
                                indent: 18,
                                endIndent: 18,
                              ),
                          ],
                        ),
                      );
                    }),

                    // Input box + helper + Save button inside card
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 54,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF383838),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: const Color(0xFF555555),
                              ),
                            ),
                            alignment: Alignment.centerLeft,
                            child: TextField(
                              controller: _otherController,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
                              decoration: const InputDecoration(
                                hintText: 'e.g. Eggplant, Coriander',
                                hintStyle: TextStyle(
                                  color: Color(0xFF9E9E9E),
                                  fontSize: 15,
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Padding(
                            padding: EdgeInsets.only(left: 4),
                            child: Text(
                              'Separate multiple items with commas',
                              style: TextStyle(
                                color: Color(0xFFD5A756),
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          GestureDetector(
                            onTap: () => context.canPop()
                                ? context.pop()
                                : context.go('/profile'),
                            child: Container(
                              width: double.infinity,
                              height: 52,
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
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
