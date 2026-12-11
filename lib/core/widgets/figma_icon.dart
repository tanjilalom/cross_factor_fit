import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Original vector artwork from the developer-ready Figma page.
class FigmaIcon extends StatelessWidget {
  const FigmaIcon(this.name, {super.key, this.color});
  final String name;
  final Color? color;
  @override
  Widget build(BuildContext context) => SvgPicture.asset(
        'assets/icons/figma_$name.svg',
        colorFilter:
            color == null ? null : ColorFilter.mode(color!, BlendMode.srcIn),
      );
}

const figmaSilverGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
    Color(0xFFF4F4F4),
    Color(0xFFBDBDBD),
    Color(0xFFE6E6E6),
    Color(0xFF9A9A9A)
  ],
  stops: [0, .45, .7, 1],
);
