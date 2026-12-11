import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/profile_sub_screen_header.dart';

/// Matches Figma "Assessment" (Religion & Allergies - node 2221:22535) 1:1.
class ReligionAllergiesScreen extends StatefulWidget {
  const ReligionAllergiesScreen({super.key});

  @override
  State<ReligionAllergiesScreen> createState() =>
      _ReligionAllergiesScreenState();
}

class _ReligionAllergiesScreenState extends State<ReligionAllergiesScreen> {
  int _selectedReligion = 0;
  final Set<int> _selectedAllergies = {0};

  static const List<String> _religions = [
    'None',
    'Halal',
    'Kosher',
    'Hindu (no beef)',
    'Jain',
    'Buddhist vegetarian',
  ];

  static const List<String> _allergies = [
    'No allergies',
    'Peanuts',
    'Tree nuts',
    'Milk / Lactose',
    'Eggs',
    'Gluten / Wheat',
    'Soy',
    'Fish',
    'Shellfish',
    'Sesame',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        illustration: true,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ProfileSubScreenHeader(title: 'Religion & allergies'),
              const SizedBox(height: 12),

              const Padding(
                padding: EdgeInsets.only(left: 4),
                child: Text(
                  'Religion',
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
                  children: List.generate(_religions.length, (i) {
                    final selected = i == _selectedReligion;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedReligion = i),
                      behavior: HitTestBehavior.opaque,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 20,
                            ),
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 10,
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  _religions[i],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? Colors.white
                                        : Colors.transparent,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: selected
                                          ? Colors.white
                                          : const Color(0xFF4A4A4A),
                                    ),
                                  ),
                                  child: selected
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
                          if (i < _religions.length - 1)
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
                ),
              ),
              const SizedBox(height: 28),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 10,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      'Allergies',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      'Select all that apply',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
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
                  children: List.generate(_allergies.length, (i) {
                    final selected = _selectedAllergies.contains(i);
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (_selectedAllergies.contains(i)) {
                            _selectedAllergies.remove(i);
                          } else {
                            _selectedAllergies.add(i);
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
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 10,
                              alignment: WrapAlignment.spaceBetween,
                              children: [
                                Text(
                                  _allergies[i],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? Colors.white
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: selected
                                          ? Colors.white
                                          : const Color(0xFF4A4A4A),
                                    ),
                                  ),
                                  child: selected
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
                          if (i < _allergies.length - 1)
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
                ),
              ),
              const SizedBox(height: 12),

              // Save Button
              GestureDetector(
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
            ],
          ),
        ),
      ),
    );
  }
}
