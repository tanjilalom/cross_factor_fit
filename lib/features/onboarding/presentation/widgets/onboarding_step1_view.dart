import 'package:flutter/material.dart';
import 'onboarding_visuals.dart';

class OnboardingStep1View extends StatelessWidget {
  const OnboardingStep1View({super.key});
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const OnboardingBadge(1),
        const SizedBox(height: 15),
        Text('Smart personalized meal plan',
            style: onboardingHeading(28, line: 34)),
        const SizedBox(height: 24),
        Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: const Color(0xFF222222),
                borderRadius: BorderRadius.circular(32),
                boxShadow: const [
                  BoxShadow(
                      color: Color(0x804B4B4B),
                      blurRadius: 24,
                      offset: Offset(0, 8))
                ]),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Your goal',
                  style: onboardingBody(12,
                      color: const Color(0xFF86B89A), line: 18)),
              Text('Lose weight', style: onboardingHeading(24, line: 30)),
              Text('−6 kg in 12 weeks', style: onboardingBody(12, line: 18)),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(child: _metric('Current', '171.96', 'lb')),
                const SizedBox(width: 8),
                Expanded(child: _metric('Target', '158.73', 'kg'))
              ]),
              const SizedBox(height: 8),
              Row(children: [
                Expanded(child: _metric('Activity', 'Moderate', '3×/wk')),
                const SizedBox(width: 8),
                Expanded(child: _metric('Daily', '2,100', 'kcal'))
              ]),
              const SizedBox(height: 8),
              Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16)),
                  child: Column(children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('BMI', style: onboardingBody(12, line: 18)),
                          Flexible(
                              child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text('24.1 · Healthy',
                                      style: onboardingBody(12, line: 18)))),
                        ]),
                    const SizedBox(height: 8),
                    Stack(alignment: Alignment.center, children: [
                      Row(children: [
                        for (var i = 0; i < 4; i++) ...[
                          if (i > 0) const SizedBox(width: 4),
                          Expanded(
                              flex: i == 1 ? 35 : 25,
                              child: Container(
                                  height: 8,
                                  decoration: BoxDecoration(
                                      color: const [
                                        Color(0xFFD4756F),
                                        Color(0xFF86B89A),
                                        Color(0xFFD4A95B),
                                        Color(0xFFD4756F)
                                      ][i],
                                      borderRadius:
                                          BorderRadius.circular(30)))),
                        ],
                      ]),
                      Align(
                          alignment: const Alignment(.05, 0),
                          child: Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: const Color(0xFFBBBBBB),
                                      width: 3)))),
                    ]),
                  ])),
            ])),
      ]));
  Widget _metric(String label, String value, String unit) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: Colors.black, borderRadius: BorderRadius.circular(16)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: onboardingBody(12, line: 18)),
          const SizedBox(height: 2),
          Text.rich(TextSpan(children: [
            TextSpan(text: value, style: onboardingBody(18, line: 26)),
            TextSpan(text: ' $unit', style: onboardingBody(12, line: 18)),
          ])),
        ]),
      );
}
