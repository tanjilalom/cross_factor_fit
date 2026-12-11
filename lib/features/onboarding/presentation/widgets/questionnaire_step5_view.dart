import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionnaireStep5View extends StatelessWidget {
  final Set<String> selectedHabits;
  final ValueChanged<String> onHabitToggled;

  const QuestionnaireStep5View({
    super.key,
    required this.selectedHabits,
    required this.onHabitToggled,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 0),

          // Overline: "Nutrition focus"
          Text(
            'Nutrition focus',
            style: GoogleFonts.outfit(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),

          // Title: "Eating well"
          Text(
            'Eating well',
            style: GoogleFonts.barlowCondensed(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0,
              height: 38 / 34,
            ),
          ),
          const SizedBox(height: 6),

          // Subtitle: "Any food habits you would like to work on?"
          Text(
            'Any food habits you would like to work on?',
            style: GoogleFonts.outfit(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.75),
            ),
          ),

          const SizedBox(height: 24),

          // Row 1: [More protein] [Drink more water]
          Row(
            children: [
              Expanded(
                child: _buildHabitPill('more_protein', 'More protein'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHabitPill('drink_water', 'Drink more water'),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Row 2: [Eat more greens] [Less sugar]
          Row(
            children: [
              Expanded(
                child: _buildHabitPill('eat_greens', 'Eat more greens'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHabitPill('less_sugar', 'Less sugar'),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Row 3: [Not right now] (occupies left half)
          Row(
            children: [
              Expanded(
                child: _buildHabitPill('not_now', 'Not right now'),
              ),
              const SizedBox(width: 12),
              const Expanded(child: SizedBox()),
            ],
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildHabitPill(String id, String label) {
    final isSelected = selectedHabits.contains(id);

    return InkWell(
      onTap: () => onHabitToggled(id),
      borderRadius: BorderRadius.circular(8.0),
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : const Color(0xFF1E211F),
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(
            color: isSelected ? Colors.white : const Color(0xFF2B2E2C),
            width: 1.0,
          ),
        ),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 15,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? const Color(0xFF000000) : Colors.white,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
