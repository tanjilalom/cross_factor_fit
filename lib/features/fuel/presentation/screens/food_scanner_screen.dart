import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/widgets/app_safe_area.dart';

class FoodScannerScreen extends StatelessWidget {
  const FoodScannerScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).height < 500;
    return Scaffold(
        backgroundColor: Colors.black,
        body: AppSafeArea(
            bottom: false,
            child: Column(children: [
              SizedBox(
                  height: 56,
                  child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: figmaHorizontalInset(context)),
                      child: Align(
                          alignment: Alignment.centerLeft,
                          child: GestureDetector(
                              onTap: () => context.canPop()
                                  ? context.pop()
                                  : context.go('/fuel'),
                              child: const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: AppIcon(Icons.close,
                                      color: Color(0xFFD4756F), size: 24)))))),
              Expanded(
                  child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: const Color(0xFF222222),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: const [
                            BoxShadow(
                                color: Color(0x804B4B4B),
                                blurRadius: 24,
                                offset: Offset(0, 8))
                          ]),
                      child: Stack(children: [
                        Padding(
                            padding: EdgeInsets.symmetric(
                                    horizontal: figmaHorizontalInset(context))
                                .copyWith(bottom: compact ? 44 : 0),
                            child: Align(
                                alignment: const Alignment(0, .25),
                                child: AspectRatio(
                                    aspectRatio: 1,
                                    child: ClipRRect(
                                        borderRadius: BorderRadius.circular(28),
                                        child: Image.asset(
                                            'assets/images/figma/img_540b0aadccee.png',
                                            fit: BoxFit.cover))))),
                        Positioned(
                            left: 12,
                            right: 12,
                            bottom: compact ? 8 : 36,
                            child: Text('Place the food inside the square',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    height: 20 / 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white))),
                      ]))),
              SizedBox(
                  height: compact ? 96 : 144,
                  child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _circle(Icons.image_outlined,
                                () => context.push('/fuel/search')),
                            GestureDetector(
                                onTap: () => context.push('/fuel/search'),
                                child: Container(
                                    width: 76,
                                    height: 76,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color: Colors.white, width: 3.3)),
                                    child: const DecoratedBox(
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle)))),
                            _circle(Icons.sync_rounded,
                                () => context.push('/fuel/search')),
                          ]))),
            ])));
  }

  Widget _circle(IconData icon, VoidCallback onTap) => GestureDetector(
      onTap: onTap,
      child: Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: Color(0x804B4B4B),
                    blurRadius: 24,
                    offset: Offset(0, 8))
              ]),
          child: AppIcon(icon, color: Colors.black, size: 20)));
}
