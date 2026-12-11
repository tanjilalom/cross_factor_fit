import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/widgets/app_safe_area.dart';
import '../controllers/profile_details.dart';

class MacroTargetsScreen extends ConsumerWidget {
  const MacroTargetsScreen({super.key});
  static const presets = [
    [20, 25, 55],
    [30, 30, 40],
    [40, 30, 30],
    [25, 45, 30]
  ];
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(macroTargetsProvider);
    return Scaffold(
        backgroundColor: Colors.black,
        body: AppSafeArea(
            illustration: true,
            child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 50,
                    figmaHorizontalInset(context), 32),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Macro targets',
                          style: GoogleFonts.barlowCondensed(
                              color: Colors.white,
                              fontSize: 20,
                              height: 1.3,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(height: 12),
                      Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Text(
                              'Share of your daily calories from each macronutrient, shown in this order:',
                              style: GoogleFonts.outfit(
                                  color: const Color(0xFFD9D9D9),
                                  fontSize: 14,
                                  height: 20 / 14))),
                      const SizedBox(height: 12),
                      Wrap(spacing: 8, runSpacing: 8, children: [
                        for (var i = 0; i < 3; i++)
                          Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                  color: const Color(0xFF444444),
                                  borderRadius: BorderRadius.circular(50),
                                  border: Border.all(
                                      color: const Color(0x408D8D8D)),
                                  boxShadow: const [
                                    BoxShadow(
                                        color: Color(0x664B4B4B),
                                        blurRadius: 8,
                                        offset: Offset(0, 2))
                                  ]),
                              child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                        width: 16,
                                        height: 16,
                                        alignment: Alignment.center,
                                        decoration: const BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle),
                                        child: Text('${i + 1}',
                                            style: GoogleFonts.outfit(
                                                color: Colors.black,
                                                fontSize: 12,
                                                height: 1))),
                                    const SizedBox(width: 6),
                                    Text(const ['Protein', 'Fat', 'Carbs'][i],
                                        style: GoogleFonts.outfit(
                                            color: const Color(0xFFD9D9D9),
                                            fontSize: 12,
                                            height: 1.5)),
                                  ])),
                      ]),
                      const SizedBox(height: 16),
                      Container(
                          decoration: BoxDecoration(
                              color: const Color(0xFF222222),
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0x408D8D8D)),
                              boxShadow: const [
                                BoxShadow(
                                    color: Color(0x804B4B4B),
                                    blurRadius: 24,
                                    offset: Offset(0, 8))
                              ]),
                          child: Column(children: [
                            for (var i = 0; i < presets.length; i++) ...[
                              if (i > 0)
                                const Divider(
                                    height: 1,
                                    color: Color(0x408D8D8D),
                                    indent: 16,
                                    endIndent: 5),
                              InkWell(
                                  onTap: () => ref
                                      .read(macroTargetsProvider.notifier)
                                      .state = List.of(presets[i]),
                                  child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 14.5),
                                      child: Row(children: [
                                        Expanded(
                                            child: Text(
                                                presets[i]
                                                    .map((v) => '$v%')
                                                    .join(', '),
                                                style: GoogleFonts.outfit(
                                                    color: Colors.white,
                                                    fontSize: 16,
                                                    height: 1.5))),
                                        Container(
                                            width: 24,
                                            height: 24,
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: selected.join(',') ==
                                                        presets[i].join(',')
                                                    ? Colors.white
                                                    : Colors.transparent,
                                                border: Border.all(
                                                    color: const Color(
                                                        0x408D8D8D))),
                                            child: selected.join(',') ==
                                                    presets[i].join(',')
                                                ? const AppIcon(Icons.check,
                                                    color: Colors.black,
                                                    size: 16)
                                                : null),
                                      ]))),
                            ],
                          ])),
                    ]))));
  }
}
