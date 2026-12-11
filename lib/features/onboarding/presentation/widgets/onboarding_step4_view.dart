import 'package:flutter/material.dart';
import 'onboarding_visuals.dart';

class OnboardingStep4View extends StatelessWidget {
  const OnboardingStep4View({super.key});
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 4),
        const OnboardingScanHero(),
        const SizedBox(height: 23),
        const OnboardingBadge(4, blue: true),
        const SizedBox(height: 15),
        Text('Scan every meal easily with AI calorie tracker',
            style: onboardingHeading(28, line: 34)),
      ]));
}
