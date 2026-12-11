import 'package:flutter/material.dart';
import 'onboarding_visuals.dart';

class OnboardingStep2View extends StatelessWidget {
  const OnboardingStep2View({super.key});
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 8),
        const OnboardingMealHero(),
        const SizedBox(height: 27),
        const OnboardingBadge(2, blue: true),
        const SizedBox(height: 15),
        Text('A week of meals, built around you',
            style: onboardingHeading(28, line: 34)),
        const SizedBox(height: 15),
        Text('Every plate adjusts to your nutrition goals, schedule and taste.',
            style: onboardingBody(14, line: 20)),
      ]));
}
