import 'package:flutter/material.dart';

/// Stacks cards when their controls would be too narrow to use comfortably.
class AdaptiveCardRow extends StatelessWidget {
  const AdaptiveCardRow({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 420) return Row(children: children);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children.map((child) {
              if (child is Flexible) return child.child;
              if (child is SizedBox && child.width != null) {
                return SizedBox(height: child.width);
              }
              return child;
            }).toList(),
          );
        },
      );
}
