import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const _muted = Color(0xFFF7F7F7);
const _silver = Color(0xFFD9D9D9);
const _coral = Color(0xFFD4756F);
const _gold = Color(0xFFD4A95B);
const _blue = Color(0xFF8AA7C4);
const _green = Color(0xFF86B89A);

TextStyle onboardingBody(double size,
        {Color color = Colors.white,
        FontWeight weight = FontWeight.w400,
        double? line}) =>
    GoogleFonts.outfit(
        fontSize: size,
        color: color,
        fontWeight: weight,
        height: (line ?? size * 1.5) / size);
TextStyle onboardingHeading(double size,
        {Color color = Colors.white, double? line}) =>
    GoogleFonts.barlowCondensed(
        fontSize: size,
        color: color,
        fontWeight: FontWeight.w700,
        height: (line ?? size + 6) / size);

class OnboardingBadge extends StatelessWidget {
  const OnboardingBadge(this.number, {super.key, this.blue = false});
  final int number;
  final bool blue;
  @override
  Widget build(BuildContext context) => Container(
        width: 52,
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: (blue ? _blue : _green).withValues(alpha: .5)),
        child: Text('$number',
            style:
                onboardingHeading(24, color: blue ? _blue : _green, line: 30)),
      );
}

class OnboardingNutritionCard extends StatelessWidget {
  const OnboardingNutritionCard({super.key, this.coach = false});
  final bool coach;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(19),
        decoration: BoxDecoration(
            color: const Color(0xFF222222),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
                color: Colors.white.withValues(alpha: .25), width: 1),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x804B4B4B),
                  blurRadius: 24,
                  offset: Offset(0, 8))
            ]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
              padding: const EdgeInsets.only(bottom: 8),
              decoration: const BoxDecoration(
                  border: Border(
                      bottom: BorderSide(color: Colors.white, width: 6))),
              child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text(
                          coach
                              ? 'Nutrition Facts & Workout'
                              : 'Nutrition Facts',
                          style: onboardingHeading(24, line: 30)),
                      Text('Today · 4 meals logged',
                          style: onboardingBody(12, color: _muted, line: 18)),
                    ])),
                Flexible(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                      Text('1,640',
                          style: onboardingBody(18,
                              weight: FontWeight.w500, line: 26)),
                      Text('of 2,100 kcal',
                          style: onboardingBody(12, line: 18)),
                    ])),
              ])),
          const SizedBox(height: 16),
          _macro('Protein', '62 / 120 g', .517, _coral, low: true),
          _macro('Fat', '51 / 70 g', .729, _gold),
          _macro('Carb', '188 / 240 g', .783, _blue),
          _macro('Fiber', '24 / 30 g', .8, _green, last: true),
          if (!coach) ...[
            const SizedBox(height: 16),
            Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(16)),
                child: Text(
                    'You are low on protein.\nTry Greek yogurt or eggs for your snack.',
                    style: onboardingBody(12, line: 16))),
          ],
        ]),
      );
  Widget _macro(String title, String value, double progress, Color color,
          {bool low = false, bool last = false}) =>
      Padding(
        padding: EdgeInsets.only(bottom: last ? 0 : 14),
        child: Column(children: [
          Row(children: [
            Text(title, style: onboardingBody(12, line: 18)),
            if (low)
              Container(
                  margin: const EdgeInsets.only(left: 6),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                      color: _coral.withValues(alpha: .5),
                      borderRadius: BorderRadius.circular(50)),
                  child: Text('LOW', style: onboardingBody(12, line: 18))),
            const Spacer(),
            Flexible(
                child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(value, style: onboardingBody(12, line: 18)))),
          ]),
          const SizedBox(height: 7),
          Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                  widthFactor: progress,
                  child: Container(
                      height: 10,
                      decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(50))))),
        ]),
      );
}

class OnboardingMealHero extends StatelessWidget {
  const OnboardingMealHero({super.key});
  @override
  Widget build(BuildContext context) => AspectRatio(
      aspectRatio: 329 / 387,
      child: LayoutBuilder(builder: (context, c) {
        final s = c.maxWidth / 329;
        return Stack(clipBehavior: Clip.none, children: [
          Positioned.fill(
              child: DecoratedBox(
                  decoration: BoxDecoration(
                      color: _silver,
                      borderRadius: BorderRadius.circular(38)))),
          Positioned(
              left: 15 * s,
              top: 15 * s,
              width: c.maxWidth,
              height: 219 * s,
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(31),
                  child: Stack(fit: StackFit.expand, children: [
                    Image.asset('assets/images/figma/img_2fbeb412b79b.png',
                        fit: BoxFit.cover),
                    Positioned(top: 14, left: 15, child: _pill('Dinner')),
                  ]))),
          Positioned(
              left: 22 * s,
              right: 22 * s,
              top: 310 * s,
              child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                  decoration: BoxDecoration(
                      color: _silver,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                            color: Color(0x591F2A3D),
                            blurRadius: 18,
                            offset: Offset(0, 13))
                      ]),
                  child: Row(children: [
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          Text('Herb chicken & peas',
                              style: onboardingBody(12,
                                  color: Colors.black, line: 18)),
                          Text('Fits your 620 kcal dinner',
                              style: onboardingBody(12,
                                  color: Colors.black, line: 18)),
                        ])),
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                            color: _green.withValues(alpha: .3),
                            borderRadius: BorderRadius.circular(50)),
                        child: Text('✓ Planned',
                            style:
                                onboardingBody(12, color: _green, line: 18))),
                  ]))),
        ]);
      }));
}

Widget _pill(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(50)),
    child:
        Text(text, style: onboardingBody(12, color: Colors.black, line: 18)));

class OnboardingScanHero extends StatelessWidget {
  const OnboardingScanHero({super.key});
  @override
  Widget build(BuildContext context) => AspectRatio(
      aspectRatio: 329 / 423,
      child: LayoutBuilder(builder: (context, c) {
        final s = c.maxWidth / 329;
        return Stack(clipBehavior: Clip.none, children: [
          Positioned.fill(
              child: DecoratedBox(
                  decoration: BoxDecoration(
                      color: _silver,
                      borderRadius: BorderRadius.circular(38)))),
          Positioned(
              top: 19 * s,
              bottom: 19 * s,
              left: 44 * s,
              right: 44 * s,
              child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: const Color(0xFF222222),
                      borderRadius: BorderRadius.circular(44),
                      boxShadow: const [
                        BoxShadow(
                            color: Color(0x801F2A3D),
                            blurRadius: 24,
                            offset: Offset(0, 18))
                      ]),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(34),
                      child: Stack(fit: StackFit.expand, children: [
                        const ColoredBox(color: Colors.black),
                        Positioned(
                            top: 52 * s,
                            bottom: 18 * s,
                            left: 0,
                            right: 0,
                            child: Image.asset(
                                'assets/images/figma/img_33cfb093eb72.png',
                                fit: BoxFit.cover)),
                        Positioned(
                            top: 8,
                            left: 72 * s,
                            right: 72 * s,
                            height: 19,
                            child: DecoratedBox(
                                decoration: BoxDecoration(
                                    color: const Color(0xFF222222),
                                    borderRadius: BorderRadius.circular(50)))),
                        Positioned(
                            left: 74 * s,
                            top: 160 * s,
                            child: _pill('Salmon · 92%')),
                        Positioned(
                            right: 20 * s,
                            top: 218 * s,
                            child: _pill('Avocado')),
                        Positioned(
                            left: 12,
                            right: 12,
                            bottom: 12,
                            child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16)),
                                child: Row(children: [
                                  Container(
                                      width: 32,
                                      height: 32,
                                      alignment: Alignment.center,
                                      decoration: const BoxDecoration(
                                          color: _green,
                                          shape: BoxShape.circle),
                                      child: const Text('✦',
                                          style:
                                              TextStyle(color: Colors.black))),
                                  const SizedBox(width: 8),
                                  Expanded(
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                        Text('Salmon Green Salad',
                                            style: onboardingHeading(12,
                                                color: Colors.black, line: 18)),
                                        Text('P 28g · F 11g · C 21g',
                                            style: onboardingBody(12,
                                                color: Colors.black, line: 18)),
                                      ])),
                                  Text('295',
                                      style: onboardingBody(14,
                                          color: Colors.black,
                                          weight: FontWeight.w500)),
                                ]))),
                      ])))),
          Positioned(top: 38 * s, right: -4, child: _pill('✦ AI recognized')),
        ]);
      }));
}
