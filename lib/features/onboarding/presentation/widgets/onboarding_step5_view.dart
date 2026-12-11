import 'package:flutter/material.dart';
import 'onboarding_visuals.dart';

class OnboardingStep5View extends StatelessWidget {
  const OnboardingStep5View({super.key});
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
            height: 377,
            decoration: BoxDecoration(
                color: const Color(0xFFD9D9D9),
                borderRadius: BorderRadius.circular(38),
                boxShadow: const [
                  BoxShadow(
                      color: Color(0x804B4B4B),
                      blurRadius: 24,
                      offset: Offset(0, 8))
                ]),
            child: Stack(clipBehavior: Clip.none, children: [
              Positioned(
                  top: 19,
                  left: 19,
                  child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(50)),
                      child: Text('All in one place',
                          style: onboardingBody(12,
                              color: const Color(0xFF1F2A3D), line: 18)))),
              const Positioned(
                  top: 54,
                  left: 15,
                  right: -15,
                  child: OnboardingNutritionCard(coach: true)),
            ])),
        const SizedBox(height: 27),
        const OnboardingBadge(5),
        const SizedBox(height: 15),
        Text('Your Personal Coach', style: onboardingHeading(28, line: 34)),
        const SizedBox(height: 15),
        Text('Meals, macros and exercise synced everyday.',
            style: onboardingBody(14, line: 20)),
      ]));
}
