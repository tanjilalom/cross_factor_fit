import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'figma_icon.dart';

class FigmaBackBar extends StatelessWidget {
  const FigmaBackBar(
      {super.key,
      this.onBack,
      this.fallback = '/home',
      this.streak = false,
      this.notifications = true});
  final VoidCallback? onBack;
  final String fallback;
  final bool streak, notifications;
  @override
  Widget build(BuildContext context) =>
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Tooltip(
          message: 'Back',
          child: GestureDetector(
              onTap: onBack ??
                  () => context.canPop() ? context.pop() : context.go(fallback),
              child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      color: const Color(0xFF222222),
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0x408D8D8D), width: .5)),
                  child: const Center(
                      child: FigmaIcon('chevron_left', color: Colors.white)))),
        ),
        Row(mainAxisSize: MainAxisSize.min, children: [
          if (streak)
            Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(8),
                    border:
                        Border.all(color: const Color(0x408D8D8D), width: .5)),
                child: Row(children: [
                  const FigmaIcon('flame'),
                  const SizedBox(width: 6),
                  Text('12',
                      style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 14,
                          height: 20 / 14,
                          fontWeight: FontWeight.w500))
                ])),
          if (notifications)
            Tooltip(
              message: 'Notifications',
              child: GestureDetector(
                  onTap: () => context.push('/notifications'),
                  child: const SizedBox(
                      width: 32,
                      height: 32,
                      child: Center(child: FigmaIcon('bell')))),
            ),
          const SizedBox(width: 8),
          GestureDetector(
              onTap: () => context.push('/subscription'),
              child: Container(
                  height: 32,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                      gradient: figmaSilverGradient,
                      borderRadius: BorderRadius.circular(8)),
                  child: Row(children: [
                    const FigmaIcon('crown'),
                    const SizedBox(width: 4),
                    Text('Pro',
                        style: GoogleFonts.outfit(
                            color: Colors.black,
                            fontSize: 14,
                            height: 20 / 14,
                            fontWeight: FontWeight.w500))
                  ]))),
        ]),
      ]);
}
