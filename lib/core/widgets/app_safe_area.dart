import 'package:flutter/material.dart';
import 'sneaker_outline_painter.dart';

double figmaHorizontalInset(BuildContext context) =>
    MediaQuery.sizeOf(context).width < 360 ? 12 : 24;

/// Minimum clearances specified in Figma node 2221:23793.
class AppSafeArea extends StatelessWidget {
  const AppSafeArea(
      {super.key,
      required this.child,
      this.bottom = true,
      this.illustration = false});

  final Widget child;
  final bool bottom;
  final bool illustration;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: bottom,
      minimum: EdgeInsets.only(top: 50, bottom: bottom ? 26 : 0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SizedBox.expand(
            child: illustration
                ? Stack(
                    fit: StackFit.expand,
                    children: [const SneakerBackgroundGraphic(), child],
                  )
                : child,
          ),
        ),
      ),
    );
  }
}
