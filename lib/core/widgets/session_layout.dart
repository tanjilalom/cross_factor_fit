import 'package:flutter/material.dart';
import 'app_safe_area.dart';

/// Keeps session controls reachable on short screens and with large text.
class SessionLayout extends StatelessWidget {
  const SessionLayout({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
                figmaHorizontalInset(context), 14),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    (constraints.maxHeight - 14).clamp(0, double.infinity),
              ),
              child: IntrinsicHeight(child: Column(children: children)),
            ),
          );
        }),
      ),
    );
  }
}
