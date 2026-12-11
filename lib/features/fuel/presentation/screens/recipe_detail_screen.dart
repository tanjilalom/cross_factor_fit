import '../../../../core/widgets/figma_back_bar.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Matches Figma "Assessment" (Recipe Detail - node 2219:16369) 1:1.
class RecipeDetailScreen extends StatelessWidget {
  const RecipeDetailScreen({super.key});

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
                    // Top Bar
                    const FigmaBackBar(fallback: '/fuel'),
                    const SizedBox(height: 12),

                    // Title
                    const Text(
                      'Recipe',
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

                    const Text(
                      'Plant protein · 30 min',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 0),

                    const Text(
                      'Masoor Dal & Roti',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Macro Summary Card
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 18, horizontal: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF222222),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Expanded(
                              child: _RecipeMacroStat(
                                  value: '450', label: 'kcal')),
                          Expanded(
                              child: _RecipeMacroStat(
                                  value: '22g', label: 'Protein')),
                          Expanded(
                              child: _RecipeMacroStat(
                                  value: '68g', label: 'Carbs')),
                          Expanded(
                              child:
                                  _RecipeMacroStat(value: '9g', label: 'Fat')),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Ingredients
                    const Text(
                      'Ingredients',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _buildIngredientRow('½ cup red lentils'),
                    const SizedBox(height: 14),
                    _buildIngredientRow('2 whole-wheat roti'),
                    const SizedBox(height: 14),
                    _buildIngredientRow('Onion, tomato'),
                    const SizedBox(height: 14),
                    _buildIngredientRow('Turmeric, cumin'),
                    const SizedBox(height: 28),

                    // Steps
                    const Text(
                      'Steps',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _buildStepRow(
                        1, 'Rinse lentils and boil with turmeric for 15 min.'),
                    const SizedBox(height: 14),
                    _buildStepRow(2, 'Fry onion, tomato and cumin.'),
                    const SizedBox(height: 14),
                    _buildStepRow(3, 'Mix into dal and simmer 5 min.'),
                    const SizedBox(height: 14),
                    _buildStepRow(4, 'Serve with warm roti.'),
                  ],
                ),
              ),
            ),

            // Bottom Action Buttons: Cancel & Done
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
                        alignment: Alignment.center,
                        child: const Text(
                          'Done',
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
          ],
        ),
      ),
    );
  }

  Widget _buildIngredientRow(String text) {
    return Row(
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: const BoxDecoration(
            color: Color(0xFF86B89A),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
            child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
        )),
      ],
    );
  }

  Widget _buildStepRow(int number, String text) {
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            color: Color(0xFF222222),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            '$number',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class _RecipeMacroStat extends StatelessWidget {
  final String value;
  final String label;

  const _RecipeMacroStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFB0B0B0),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
