import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'figma_icon.dart';

class FigmaBottomNavigation extends StatelessWidget {
  const FigmaBottomNavigation(
      {super.key, required this.selectedIndex, this.onSelect});
  final int selectedIndex;
  final ValueChanged<int>? onSelect;
  void _goBranch(BuildContext context, int index) {
    if (onSelect != null) {
      onSelect!(index);
    } else {
      context.go(
          const ['/home', '/fuel', '/train', '/recover', '/profile'][index]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final extraInset =
        (MediaQuery.paddingOf(context).bottom - 26).clamp(0.0, double.infinity);
    final selected = selectedIndex;
    final labelHeight = MediaQuery.textScalerOf(context).scale(12) * 1.5;
    final extraLabelHeight = (labelHeight - 18).clamp(0.0, double.infinity);
    return SafeArea(
      top: false,
      bottom: false,
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SizedBox(
              height: 97 + extraInset + extraLabelHeight,
              child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.bottomCenter,
                  children: [
                    Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: 68 + extraInset + extraLabelHeight,
                        child: const FittedBox(
                            fit: BoxFit.fill,
                            child: SizedBox(
                                width: 375,
                                height: 68,
                                child: FigmaIcon('nav_background')))),
                    Positioned(
                        left: 0,
                        right: 0,
                        bottom: 11 + extraInset,
                        height: 48 + extraLabelHeight,
                        child: Row(children: [
                          for (var i = 0; i < 5; i++)
                            Expanded(
                                child: Semantics(
                                    button: true,
                                    selected: i == selected,
                                    child: GestureDetector(
                                      onTap: () => _goBranch(context, i),
                                      behavior: HitTestBehavior.opaque,
                                      child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            if (i != 2)
                                              FigmaIcon(
                                                  const [
                                                    'home',
                                                    'fuel',
                                                    'train',
                                                    'recover',
                                                    'profile'
                                                  ][i],
                                                  color: i == selected
                                                      ? Colors.black
                                                      : const Color(0xFF595959))
                                            else
                                              const SizedBox(height: 20),
                                            const SizedBox(height: 4),
                                            Text(
                                                const [
                                                  'Home',
                                                  'Fuel',
                                                  'Train',
                                                  'Recover',
                                                  'Profile'
                                                ][i],
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: GoogleFonts.outfit(
                                                    color: i == selected
                                                        ? Colors.black
                                                        : const Color(
                                                            0xFF595959),
                                                    fontSize: 12,
                                                    height: 18 / 12)),
                                          ]),
                                    ))),
                        ])),
                    Positioned(
                        top: 5,
                        child: GestureDetector(
                            onTap: () => _goBranch(context, 2),
                            child: Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                    color: Colors.black,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: const Color(0x40F7F7F7)),
                                    boxShadow: const [
                                      BoxShadow(
                                          color: Color(0x40FFFFFF),
                                          blurRadius: 50,
                                          spreadRadius: 10),
                                      BoxShadow(
                                          color: Color(0x33FFFFFF),
                                          blurRadius: 100)
                                    ]),
                                child:
                                    const Center(child: FigmaIcon('train'))))),
                  ])),
        ),
      ),
    );
  }
}
