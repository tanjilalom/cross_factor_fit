import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'figma_icon.dart';

class AppTopHeader extends StatelessWidget {
  const AppTopHeader(
      {super.key,
      this.dateText = 'Tuesday, June 10',
      required this.title,
      this.streakCount,
      this.showNotificationIcon = true,
      this.showProBadge = true,
      this.bellBeforePro = false,
      this.onProTap,
      this.trailing});
  final String dateText, title;
  final int? streakCount;
  final bool showNotificationIcon, showProBadge, bellBeforePro;
  final VoidCallback? onProTap;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) {
    final pro = InkWell(
        onTap: onProTap ?? () => context.push('/subscription'),
        borderRadius: BorderRadius.circular(8),
        child: Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
                gradient: figmaSilverGradient,
                borderRadius: BorderRadius.circular(8)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const FigmaIcon('crown'),
              const SizedBox(width: 4),
              Text('Pro',
                  style: GoogleFonts.outfit(
                      color: Colors.black,
                      fontSize: 14,
                      height: 20 / 14,
                      fontWeight: FontWeight.w500)),
            ])));
    final bell = InkWell(
        onTap: () => context.push('/notifications'),
        child: const SizedBox(
            width: 32, height: 32, child: Center(child: FigmaIcon('bell'))));
    return Row(children: [
      Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(dateText,
            style: GoogleFonts.outfit(
                color: const Color(0xFFF7F7F7), fontSize: 14, height: 20 / 14)),
        Text(title,
            style: GoogleFonts.barlowCondensed(
                color: Colors.white,
                fontSize: 20,
                height: 26 / 20,
                fontWeight: FontWeight.w700)),
      ])),
      if (streakCount != null) ...[
        Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
                color: const Color(0xFF222222),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0x408D8D8D), width: .5)),
            child: Row(children: [
              const FigmaIcon('flame'),
              const SizedBox(width: 6),
              Text('$streakCount',
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 14,
                      height: 20 / 14,
                      fontWeight: FontWeight.w500)),
            ])),
        const SizedBox(width: 8),
      ],
      if (bellBeforePro) ...[
        if (showNotificationIcon) bell,
        if (showNotificationIcon && showProBadge) const SizedBox(width: 8),
        if (showProBadge) pro,
      ] else ...[
        if (showProBadge) pro,
        if (showNotificationIcon && showProBadge) const SizedBox(width: 8),
        if (showNotificationIcon) bell,
      ],
      if (trailing != null) ...[const SizedBox(width: 8), trailing!],
    ]);
  }
}
