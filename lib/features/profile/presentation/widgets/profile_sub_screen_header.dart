import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/widgets/figma_back_bar.dart';

class ProfileSubScreenHeader extends StatelessWidget {
  const ProfileSubScreenHeader({super.key, required this.title, this.onBack});
  final String title;
  final VoidCallback? onBack;
  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        FigmaBackBar(
            onBack: onBack,
            fallback: '/profile',
            streak: true,
            notifications: false),
        const SizedBox(height: 12),
        Text(title,
            style: GoogleFonts.barlowCondensed(
                color: Colors.white,
                fontSize: 20,
                height: 1.3,
                fontWeight: FontWeight.w700)),
      ]);
}
