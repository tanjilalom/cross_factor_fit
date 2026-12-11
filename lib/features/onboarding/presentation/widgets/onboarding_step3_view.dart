import 'package:flutter/material.dart';
import 'onboarding_visuals.dart';

class OnboardingStep3View extends StatelessWidget {
  const OnboardingStep3View({super.key});
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const OnboardingBadge(3),
        const SizedBox(height: 15),
        Text('Master your macros for\nnutritional balance',
            style: onboardingHeading(28, line: 34)),
        const SizedBox(height: 24),
        const OnboardingNutritionCard(),
        const SizedBox(height: 20),
      ]));
}
