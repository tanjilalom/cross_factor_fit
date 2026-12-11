import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';

import '../widgets/profile_sub_screen_header.dart';

/// Matches Figma "Assessment" (Medical Restrictions - node 2221:22728) 1:1.
class MedicalRestrictionsScreen extends StatefulWidget {
  const MedicalRestrictionsScreen({super.key});

  @override
  State<MedicalRestrictionsScreen> createState() =>
      _MedicalRestrictionsScreenState();
}

class _MedicalRestrictionsScreenState extends State<MedicalRestrictionsScreen> {
  int _selectedIndex = 0;

  static const List<String> _options = [
    'None',
    'Diabetes',
    'Hypertension',
    'Celiac',
    'PCOS',
  ];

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
              const ProfileSubScreenHeader(title: 'Medical restrictions'),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF383838)),
                ),
                child: Column(
                  children: List.generate(_options.length, (i) {
                    final selected = i == _selectedIndex;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedIndex = i),
                      behavior: HitTestBehavior.opaque,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14.5,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                    child: Text(
                                  _options[i],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                )),
                                Container(
                                  width: 24,
                                  height: 24,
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
