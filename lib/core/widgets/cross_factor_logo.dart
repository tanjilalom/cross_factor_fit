import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Renders the iconic "Cross Factor FIT" logo with Gothic calligraphy
/// and the distinctive flared cross emblem.
class CrossFactorLogo extends StatelessWidget {
  final double scale;
  final Color textColor;
  final Color crossColor;

  const CrossFactorLogo({
    super.key,
    this.scale = 1.0,
    this.textColor = Colors.white,
    this.crossColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Exact Figma Gothic Emblem asset (`2333:1790`)
          Image.asset(
            'assets/images/cross_factor_emblem.png',
            width: 270 * scale,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Cross Fac',
                    style: GoogleFonts.unifrakturMaguntia(
                      fontSize: 42 * scale,
                      color: textColor,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 1.0,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(width: 1),
                  Transform.translate(
                    offset: Offset(0, 4 * scale),
                    child: SizedBox(
                      width: 34 * scale,
                      height: 60 * scale,
                      child: CustomPaint(
                        painter: _GothicCrossPainter(color: crossColor),
                      ),
                    ),
                  ),
                  const SizedBox(width: 1),
                  Text(
                    'or',
                    style: GoogleFonts.unifrakturMaguntia(
                      fontSize: 42 * scale,
                      color: textColor,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 1.0,
                      height: 1.0,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 6),
          // Sub-brand "FIT" in bold condensed geometric uppercase
          Text(
            'FIT',
            style: GoogleFonts.barlowCondensed(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: textColor,
              letterSpacing: 5.0,
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom painter that draws the flared Gothic Cross with pointed triangular serifs
class _GothicCrossPainter extends CustomPainter {
  final Color color;

  _GothicCrossPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    // Crossbar center is at ~40% of height
    final cy = h * 0.38;

    final path = Path();

    // Cross geometry:
    // Vertical stem width: ~5
    // Horizontal crossbar width: ~26
    const stemW = 5.5;
    const barH = 5.5;

    // Top tip: sharp point with flared base
    path.moveTo(cx, 0); // top apex
    path.lineTo(cx + stemW * 1.3, h * 0.08); // flare right
    path.lineTo(cx + stemW / 2, h * 0.14); // tuck in to stem
    path.lineTo(cx + stemW / 2, cy - barH / 2); // down to crossbar top

    // Right arm
    path.lineTo(w - w * 0.15, cy - barH / 2);
    path.lineTo(w - w * 0.05, cy - barH * 1.3); // flare up
    path.lineTo(w, cy); // right apex
    path.lineTo(w - w * 0.05, cy + barH * 1.3); // flare down
    path.lineTo(w - w * 0.15, cy + barH / 2); // tuck in
    path.lineTo(cx + stemW / 2, cy + barH / 2); // back to stem

    // Bottom shaft (longer)
    path.lineTo(cx + stemW / 2, h - h * 0.18);
    path.lineTo(cx + stemW * 1.6, h - h * 0.08); // flare out
    path.lineTo(cx, h); // bottom apex
    path.lineTo(cx - stemW * 1.6, h - h * 0.08); // flare left
    path.lineTo(cx - stemW / 2, h - h * 0.18);

    // Left arm
    path.lineTo(cx - stemW / 2, cy + barH / 2);
    path.lineTo(w * 0.15, cy + barH / 2);
    path.lineTo(w * 0.05, cy + barH * 1.3); // flare down
    path.lineTo(0, cy); // left apex
    path.lineTo(w * 0.05, cy - barH * 1.3); // flare up
    path.lineTo(w * 0.15, cy - barH / 2);
    path.lineTo(cx - stemW / 2, cy - barH / 2);

    // Back to top
    path.lineTo(cx - stemW / 2, h * 0.14);
    path.lineTo(cx - stemW * 1.3, h * 0.08);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _GothicCrossPainter oldDelegate) =>
      oldDelegate.color != color;
}
