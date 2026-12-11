import 'package:flutter/material.dart';
import 'app_safe_area.dart';

/// Designer clearances, with larger device insets taking precedence.
class BatchOneSafeArea extends StatelessWidget {
  const BatchOneSafeArea({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppSafeArea(child: child);
  }
}
