import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/figma_back_bar.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Matches Figma "Assessment" (Update Diet Plan - node 2219:16285) 1:1.
class UpdateDietPlanScreen extends StatefulWidget {
  const UpdateDietPlanScreen({super.key});

  @override
  State<UpdateDietPlanScreen> createState() => _UpdateDietPlanScreenState();
}

class _UpdateDietPlanScreenState extends State<UpdateDietPlanScreen> {
  final TextEditingController _heightController =
      TextEditingController(text: '5.6');
  final TextEditingController _weightController =
      TextEditingController(text: '75');
  final TextEditingController _targetWeightController =
      TextEditingController(text: '63');
  String _weeklyGoal = 'Lose 2 lb per week';
  String _activityLevel = 'Lightly Active';

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    _targetWeightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
                    figmaHorizontalInset(context), 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Bar: Back Button + Notification + Pro pill
                    const FigmaBackBar(fallback: '/fuel'),
                    const SizedBox(height: 12),

                    // Title
                    const Text(
                      'Update Diet Plan',
                      style: TextStyle(
                        fontFamily: 'BarlowCondensed_700',
                        fontSize: 20,
                        height: 1.3,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Info Banner
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF222222),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: AppIcon(
                              Icons.auto_awesome_outlined,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'AI uses these details to calculate your calories, macros and water target.',
                              style: TextStyle(
                                color: Color(0xFFE0E0E0),
                                fontSize: 13,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),

                    // Your Height *
                    _buildLabel('Your Height'),
                    const SizedBox(height: 0),
                    Container(
                      height: 60,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF222222),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _heightController,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'cm',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Your Weight *
                    _buildLabel('Your Weight'),
                    const SizedBox(height: 10),
                    Container(
                      height: 60,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF222222),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _weightController,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'lb',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Weekly Goal *
                    _buildLabel('Weekly Goal'),
                    const SizedBox(height: 10),
                    Container(
                      height: 60,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF222222),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _weeklyGoal,
                          isExpanded: true,
                          dropdownColor: const Color(0xFF222222),
                          icon: const AppIcon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Colors.white,
                          ),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'Lose 2 lb per week',
                              child: Text('Lose 2 lb per week'),
                            ),
                            DropdownMenuItem(
                              value: 'Lose 1 lb per week',
                              child: Text('Lose 1 lb per week'),
                            ),
                            DropdownMenuItem(
                              value: 'Maintain weight',
                              child: Text('Maintain weight'),
                            ),
                            DropdownMenuItem(
                              value: 'Gain 1 lb per week',
                              child: Text('Gain 1 lb per week'),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) setState(() => _weeklyGoal = v);
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Target Weight *
                    _buildLabel('Target Weight'),
                    const SizedBox(height: 10),
                    Container(
                      height: 60,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF222222),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _targetWeightController,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          const Text(
                            'lb',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Your Activity Level *
                    _buildLabel('Your Activity Level'),
                    const SizedBox(height: 10),
                    Container(
                      height: 60,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF222222),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _activityLevel,
                          isExpanded: true,
                          dropdownColor: const Color(0xFF222222),
                          icon: const AppIcon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Colors.white,
                          ),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'Lightly Active',
                              child: Text('Lightly Active'),
                            ),
                            DropdownMenuItem(
                              value: 'Moderately Active',
                              child: Text('Moderately Active'),
                            ),
                            DropdownMenuItem(
                              value: 'Very Active',
                              child: Text('Very Active'),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) setState(() => _activityLevel = v);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Action Buttons: Cancel & Update
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => context.canPop()
                          ? context.pop()
                          : context.go('/fuel'),
                      child: Container(
                        height: 54,
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A0A0A),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFF222222)),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => context.canPop()
                          ? context.pop()
                          : context.go('/fuel'),
                      child: Container(
                        height: 54,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppIcon(
                              Icons.auto_awesome_outlined,
                              color: Colors.black,
                              size: 18,
                            ),
                            SizedBox(width: 8),
                            Flexible(
                                child: Text(
                              'Update',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            )),
                          ],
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
    );
  }

  Widget _buildLabel(String text) {
    return RichText(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        children: const [
          TextSpan(
            text: ' *',
            style: TextStyle(
              color: Color(0xFF8A4A48),
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
