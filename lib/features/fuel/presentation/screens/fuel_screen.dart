import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_top_header.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'fuel_locked_view.dart';

/// Matches Figma "Food" (node 2219:15794) and "Food locked" (node 2219:15416) 1:1.
class FuelScreen extends StatefulWidget {
  const FuelScreen({super.key});

  @override
  State<FuelScreen> createState() => _FuelScreenState();
}

class _FuelScreenState extends State<FuelScreen> {
  bool _isLocked = false;
  int _selectedDayIndex = 6; // M 12 is dark selected in Figma
  int _waterOz = 40;
  String _selectedFocus = 'Standard';
  String _selectedPortion = '1';
  String _selectedMealSlot = 'Lunch';

  static const List<Map<String, dynamic>> _days = [
    {'day': 'T', 'num': '6', 'dot': true},
    {'day': 'W', 'num': '7', 'dot': false},
    {'day': 'T', 'num': '8', 'dot': true},
    {'day': 'F', 'num': '9', 'dot': true},
    {'day': 'S', 'num': '10', 'dot': false},
    {'day': 'S', 'num': '11', 'dot': true},
    {'day': 'M', 'num': '12', 'dot': true},
  ];

  @override
  Widget build(BuildContext context) {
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
              AppTopHeader(
                  title: 'Fuel',
                  bellBeforePro: true,
                  onProTap: () => setState(() => _isLocked = !_isLocked),
                  trailing: GestureDetector(
                      onTap: () => context.push('/fuel/update-diet'),
                      child: const SizedBox(
                          width: 32,
                          height: 32,
                          child: AppIcon(Icons.edit_outlined, size: 16)))),
              const SizedBox(height: 18),

              // 7-Day Week Strip
              Row(
                children: List.generate(_days.length, (i) {
                  final d = _days[i];
                  final isDark = i == _selectedDayIndex;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: i == _days.length - 1 ? 0 : 6,
                      ),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedDayIndex = i),
                        child: Container(
                          constraints: const BoxConstraints(minHeight: 68),
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF222222)
                                : const Color(0xFFE5E5E5),
                            borderRadius: BorderRadius.circular(12),
                            border: isDark
                                ? Border.all(color: const Color(0xFF3A3A3A))
                                : null,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                d['day'] as String,
                                maxLines: 1,
                                style: TextStyle(
                                  color: isDark
                                      ? const Color(0xFFB0B0B0)
                                      : const Color(0xFF4A4A4A),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                d['num'] as String,
                                maxLines: 1,
                                style: TextStyle(
                                  color: isDark ? Colors.white : Colors.black,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (d['dot'] == true)
                                Container(
                                  width: 4,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: isDark ? Colors.white : Colors.black,
                                    shape: BoxShape.circle,
                                  ),
                                )
                              else
                                const SizedBox(height: 4),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 16),

              // Calorie Ring & Macro Progress Card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF333333)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        // Left Ring
                        SizedBox(
                          width: 120,
                          height: 120,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CustomPaint(
                                size: const Size(120, 120),
                                painter: _FuelCalorieRingPainter(
                                  progress: _isLocked ? 0.0 : 0.28,
                                ),
                              ),
                              const FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '1,440',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          height: 1.5,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        'kcal left',
                                        style: TextStyle(
                                          color: Color(0xFF9E9E9E),
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  )),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),

                        // Right Macros
                        const Expanded(
                          child: Column(
                            children: [
                              _MacroBarRow(
                                label: 'Protein',
                                current: '18',
                                total: '/135g',
                                progress: 0.13,
                              ),
                              SizedBox(height: 14),
                              _MacroBarRow(
                                label: 'Carbs',
                                current: '26',
                                total: '/242g',
                                progress: 0.11,
                              ),
                              SizedBox(height: 14),
                              _MacroBarRow(
                                label: 'Fat',
                                current: '5',
                                total: '/62g',
                                progress: 0.08,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    const Divider(color: Color(0xFF333333), height: 1),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 10,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _buildBottomStat('Eaten ', '220'),
                        _buildBottomStat('Target ', '2067'),
                        _buildBottomStat('Hydration ', '38%'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Section: Today + Undo
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Today',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _waterOz = (_waterOz - 8).clamp(0, 84);
                      });
                    },
                    child: const Row(
                      children: [
                        AppIcon(
                          Icons.undo_rounded,
                          color: Color(0xFFD4756F),
                          size: 16,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Undo',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Hydration Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF333333)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RichText(
                          text: TextSpan(
                            text: '$_waterOz',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                            children: const [
                              TextSpan(
                                text: '/84 oz',
                                style: TextStyle(
                                  color: Color(0xFF9E9E9E),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        RichText(
                          text: const TextSpan(
                            text: '38',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                            children: [
                              TextSpan(
                                text: '/100',
                                style: TextStyle(
                                  color: Color(0xFF9E9E9E),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    // 12 Capsule Bars
                    Row(
                      children: List.generate(12, (idx) {
                        final filled = idx < 5;
                        return Expanded(
                          child: Container(
                            height: 28,
                            margin: EdgeInsets.only(right: idx == 11 ? 0 : 5),
                            decoration: BoxDecoration(
                              color: filled
                                  ? Colors.white
                                  : const Color(0xFF0A0A0A),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 14),
                    // +8, +16, +24 buttons
                    Row(
                      children: [
                        _buildWaterQuickBtn('+8', 8),
                        const SizedBox(width: 8),
                        _buildWaterQuickBtn('+16', 16),
                        const SizedBox(width: 8),
                        _buildWaterQuickBtn('+24', 24),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Custom amount row
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 44,
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0A0A0A),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            alignment: Alignment.centerLeft,
                            child: const Text(
                              'Custom amount (oz)',
                              style: TextStyle(
                                color: Color(0xFFB0B0B0),
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const AppIcon(
                            Icons.add,
                            color: Colors.black,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              if (_isLocked)
                const FuelLockedSection()
              else ...[
                const SizedBox(height: 20),

                // AI Insight Section
                const Text(
                  'AI insight',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFF333333)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const AppIcon(
                          Icons.auto_awesome_outlined,
                          color: Colors.black,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          "You're 117g short on protein. A chicken breast or Greek yogurt closes most of the gap.",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Targets Section
                const Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  children: [
                    Text(
                      'Targets',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppIcon(
                          Icons.auto_awesome_outlined,
                          color: Color(0xFF86B89A),
                          size: 14,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'AI plan',
                          style: TextStyle(
                            color: Color(0xFFB0B0B0),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFF2E2E2E)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Inner My diet plan dark card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A0A0A),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 10,
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                const Text(
                                  'My diet plan',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () =>
                                      context.push('/fuel/update-diet'),
                                  child: const Row(
                                    children: [
                                      AppIcon(
                                        Icons.edit_outlined,
                                        color: Colors.white,
                                        size: 14,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        'Update',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            const Wrap(
                              spacing: 8,
                              runSpacing: 10,
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                _DietStatItem(label: 'Age', value: '28'),
                                _DietStatItem(label: 'Height', value: '5.6 ft'),
                                _DietStatItem(
                                  label: 'Weight',
                                  value: '159.6 lbs',
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            const Wrap(
                              spacing: 8,
                              runSpacing: 10,
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                _DietStatItem(
                                  label: 'Target',
                                  value: '140 lbs',
                                ),
                                _DietStatItem(
                                  label: 'Weekly',
                                  value: '-0.2 lb',
                                ),
                                _DietStatItem(
                                  label: 'Activity',
                                  value: 'Lightly',
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      _buildCalcRow('BMR (resting)', '1663 kcal'),
                      const SizedBox(height: 8),
                      _buildCalcRow('Maintenance (TDEE)', '2287 kcal'),
                      const SizedBox(height: 8),
                      _buildCalcRow('Deficit', '-220 kcal'),
                      const SizedBox(height: 10),
                      const Divider(color: Color(0xFF2E2E2E), height: 1),
                      const SizedBox(height: 10),
                      const Text(
                        'Reach 140 lbs in ~60 weeks at this pace.',
                        style: TextStyle(
                          color: Color(0xFF8E8E8E),
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Focus',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: ['Standard', 'DASH', 'Diabetic'].map((focus) {
                          final selected = _selectedFocus == focus;
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: focus == 'Diabetic' ? 0 : 8,
                              ),
                              child: GestureDetector(
                                onTap: () =>
                                    setState(() => _selectedFocus = focus),
                                child: Container(
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? Colors.white
                                        : const Color(0xFF0A0A0A),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    focus,
                                    style: TextStyle(
                                      color: selected
                                          ? Colors.black
                                          : Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A0A0A),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(
                                child: _TargetMacroCol(
                                    value: '2067', label: 'kcal')),
                            Expanded(
                                child: _TargetMacroCol(
                                    value: '135g', label: 'Protein')),
                            Expanded(
                                child: _TargetMacroCol(
                                    value: '242g', label: 'Carbs')),
                            Expanded(
                                child: _TargetMacroCol(
                                    value: '62g', label: 'Fat')),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Container(
                        width: double.infinity,
                        height: 46,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'Set as my daily goal',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // AI Suggested Meals Section
                const Wrap(
                  spacing: 8,
                  runSpacing: 10,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    AppIcon(
                      Icons.auto_awesome_outlined,
                      color: Color(0xFF86B89A),
                      size: 16,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'AI suggested meals',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFF2E2E2E)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Picked to close today's gap",
                        style: TextStyle(
                          color: Color(0xFF9E9E9E),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A0A0A),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '1847',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'kcal left',
                                    style: TextStyle(
                                      color: Color(0xFF8E8E8E),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '117g',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Protein left',
                                    style: TextStyle(
                                      color: Color(0xFF8E8E8E),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Best Match Card
                      GestureDetector(
                        onTap: () => context.push('/fuel/recipe'),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0A0A0A),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFF333333)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 8,
                                runSpacing: 10,
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      'BEST MATCH',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  const Text(
                                    'Omega-3 · 35 min',
                                    style: TextStyle(
                                      color: Color(0xFF9E9E9E),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Fish Curry with Rice',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Wrap(
                                spacing: 8,
                                runSpacing: 10,
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    '520 kcal',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                  SizedBox(width: 14),
                                  Text(
                                    '36g P',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                  SizedBox(width: 14),
                                  Text(
                                    '55g C',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                  SizedBox(width: 14),
                                  Text(
                                    '16g F',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(3),
                                child: const LinearProgressIndicator(
                                  value: 0.31,
                                  minHeight: 5,
                                  backgroundColor: Color(0xFF222222),
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Color(0xFF9E9E9E),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Fills 31% of protein gap',
                                style: TextStyle(
                                  color: Color(0xFF8E8E8E),
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // 3 Suggested Meals
                      _buildMealSuggestionRow(
                        percent: '41%',
                        progress: 0.41,
                        title: 'Grilled Chicken Rice Bowl',
                        subtitle: 'High protein · 540 kcal · 48g P · 25m',
                      ),
                      const SizedBox(height: 8),
                      _buildMealSuggestionRow(
                        percent: '24%',
                        progress: 0.24,
                        title: 'Paneer Tikka Wrap',
                        subtitle: 'Vegetarian · 480 kcal · 28g P · 20m',
                      ),
                      const SizedBox(height: 8),
                      _buildMealSuggestionRow(
                        percent: '29%',
                        progress: 0.29,
                        title: 'Tuna Chickpea Salad',
                        subtitle: 'Light · 380 kcal · 34g P · 10m',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Food Log Section
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Food log',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: [
                        AppIcon(
                          Icons.auto_awesome_outlined,
                          color: Color(0xFF86B89A),
                          size: 14,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'AI',
                          style: TextStyle(
                            color: Color(0xFFB0B0B0),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFF2E2E2E)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Input Row ("2 egg" + AI button)
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 46,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0A0A0A),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              alignment: Alignment.centerLeft,
                              child: const Text(
                                '2 egg',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const AppIcon(
                              Icons.auto_awesome_outlined,
                              color: Colors.black,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Scan food & Search food cards
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => context.push('/fuel/scanner'),
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0A0A0A),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const AppIcon(
                                        Icons.crop_free_rounded,
                                        color: Colors.black,
                                        size: 18,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    const Text(
                                      'Scan food',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    const Text(
                                      'Point camera at food',
                                      style: TextStyle(
                                        color: Color(0xFF9E9E9E),
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => context.push('/fuel/search'),
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0A0A0A),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const AppIcon(
                                        Icons.search_rounded,
                                        color: Colors.black,
                                        size: 18,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    const Text(
                                      'Search food',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    const Text(
                                      'From 10k+ foods',
                                      style: TextStyle(
                                        color: Color(0xFF9E9E9E),
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Quick star tags
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: ['Oats', '2 egg', 'Chicken', 'Banana'].map((
                            tag,
                          ) {
                            return Container(
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0A0A0A),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  const AppIcon(
                                    Icons.star_rounded,
                                    color: Colors.white,
                                    size: 13,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    tag,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Active Food Entry Box ("2 egg")
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A0A0A),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '2 egg',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                AppIcon(
                                  Icons.close,
                                  color: Color(0xFF8A4A48),
                                  size: 16,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            const Row(
                              children: [
                                Expanded(
                                  child: _MiniMacroBox(
                                    value: '156',
                                    label: 'kcal',
                                  ),
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: _MiniMacroBox(
                                    value: '12',
                                    label: 'protein',
                                  ),
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: _MiniMacroBox(
                                    value: '2',
                                    label: 'carbs',
                                  ),
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: _MiniMacroBox(
                                    value: '10',
                                    label: 'fat',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Wrap(
                              spacing: 8,
                              runSpacing: 10,
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                const Text(
                                  'Portion · 156 kcal',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                                Container(
                                  height: 34,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF222222),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Row(
                                    children: [
                                      AppIcon(
                                        Icons.remove,
                                        color: Colors.white,
                                        size: 14,
                                      ),
                                      SizedBox(width: 24),
                                      Text(
                                        '1×',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(width: 24),
                                      AppIcon(
                                        Icons.add,
                                        color: Colors.white,
                                        size: 14,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: ['½', '1', '1½', '2'].map((p) {
                                final isSelected = _selectedPortion == p;
                                return Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      right: p == '2' ? 0 : 8,
                                    ),
                                    child: GestureDetector(
                                      onTap: () =>
                                          setState(() => _selectedPortion = p),
                                      child: Container(
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? Colors.white
                                              : const Color(0xFF222222),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          p,
                                          style: TextStyle(
                                            color: isSelected
                                                ? Colors.black
                                                : Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 14),
                            const Text(
                              'Choose meal',
                              style: TextStyle(
                                color: Color(0xFFB0B0B0),
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                'Breakfast',
                                'Lunch',
                                'Snack',
                                'Dinner'
                              ].map((meal) {
                                final isSelected = _selectedMealSlot == meal;
                                return GestureDetector(
                                  onTap: () =>
                                      setState(() => _selectedMealSlot = meal),
                                  child: Container(
                                    width: 96,
                                    height: 34,
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? Colors.white
                                          : const Color(0xFF222222),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      meal,
                                      style: TextStyle(
                                        color: isSelected
                                            ? Colors.black
                                            : Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 14),
                            Container(
                              width: double.infinity,
                              height: 46,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                'Save to log',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Logged Breakfast Item
                      const Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        spacing: 8,
                        children: [
                          Text(
                            'Breakfast',
                            style: TextStyle(
                              color: Color(0xFFB0B0B0),
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            '220 kcal',
                            style: TextStyle(
                              color: Color(0xFFB0B0B0),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Divider(color: Color(0xFF2E2E2E), height: 1),
                      const SizedBox(height: 10),
                      const Wrap(
                        spacing: 8,
                        runSpacing: 10,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Greek yogurt & berries',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'P 18g · C 26g · F 5g',
                                style: TextStyle(
                                  color: Color(0xFF9E9E9E),
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                '220',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                              SizedBox(width: 12),
                              AppIcon(
                                Icons.close,
                                color: Color(0xFFD4756F),
                                size: 16,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomStat(String label, String value) {
    return RichText(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        children: [
          TextSpan(
            text: value,
            style: const TextStyle(
              color: Color(0xFF9E9E9E),
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWaterQuickBtn(String label, int addOz) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _waterOz = (_waterOz + addOz).clamp(0, 84);
          });
        },
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0A),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppIcon(
                Icons.water_drop_outlined,
                color: Color(0xFF6DA8E5),
                size: 15,
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalcRow(String label, String value) {
    return Wrap(
      spacing: 8,
      runSpacing: 10,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF9E9E9E),
            fontSize: 12,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildMealSuggestionRow({
    required String percent,
    required double progress,
    required String title,
    required String subtitle,
  }) {
    return GestureDetector(
      onTap: () => context.push('/fuel/recipe'),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF0A0A0A),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 38,
              height: 38,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 2.5,
                    backgroundColor: const Color(0xFF222222),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF86B89A),
                    ),
                  ),
                  Text(
                    percent,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF9E9E9E),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const AppIcon(
              Icons.chevron_right,
              color: Color(0xFF9E9E9E),
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}

class _MacroBarRow extends StatelessWidget {
  final String label;
  final String current;
  final String total;
  final double progress;

  const _MacroBarRow({
    required this.label,
    required this.current,
    required this.total,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 10,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            RichText(
              text: TextSpan(
                text: current,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                children: [
                  TextSpan(
                    text: total,
                    style: const TextStyle(
                      color: Color(0xFF9E9E9E),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LayoutBuilder(
          builder: (context, constraints) {
            final barWidth = constraints.maxWidth * progress;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 4,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A0A0A),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Container(
                  height: 4,
                  width: barWidth.clamp(6.0, constraints.maxWidth),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD4756F),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _DietStatItem extends StatelessWidget {
  final String label;
  final String value;

  const _DietStatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 82,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF8E8E8E),
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _TargetMacroCol extends StatelessWidget {
  final String value;
  final String label;

  const _TargetMacroCol({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF8E8E8E),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class _MiniMacroBox extends StatelessWidget {
  final String value;
  final String label;

  const _MiniMacroBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFB0B0B0),
              fontSize: 10.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _FuelCalorieRingPainter extends CustomPainter {
  final double progress;

  _FuelCalorieRingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 10) / 2;

    final trackPaint = Paint()
      ..color = const Color(0xFF3A3A3A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;

    canvas.drawCircle(center, radius, trackPaint);

    if (progress > 0) {
      final arcPaint = Paint()
        ..color = const Color(0xFFD4756F)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        arcPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _FuelCalorieRingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
