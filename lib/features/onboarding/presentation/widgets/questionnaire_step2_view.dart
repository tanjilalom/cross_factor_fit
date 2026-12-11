import '../../../../core/widgets/app_icon.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionnaireStep2View extends StatefulWidget {
  final int heightCm;
  final int weightLb;
  final ValueChanged<int> onHeightChanged;
  final ValueChanged<int> onWeightChanged;

  const QuestionnaireStep2View({
    super.key,
    required this.heightCm,
    required this.weightLb,
    required this.onHeightChanged,
    required this.onWeightChanged,
  });

  @override
  State<QuestionnaireStep2View> createState() => _QuestionnaireStep2ViewState();
}

class _QuestionnaireStep2ViewState extends State<QuestionnaireStep2View> {
  Timer? _holdTimer;

  void _startContinuousChange(VoidCallback action) {
    action();
    _holdTimer?.cancel();
    _holdTimer = Timer.periodic(const Duration(milliseconds: 90), (_) {
      action();
    });
  }

  void _stopContinuousChange() {
    _holdTimer?.cancel();
    _holdTimer = null;
  }

  double get _calculatedBmi {
    if (widget.heightCm <= 0) return 22.8;
    final weightKg = widget.weightLb * 0.45359237;
    final heightM = widget.heightCm / 100.0;
    final bmi = weightKg / (heightM * heightM);
    return double.parse(bmi.toStringAsFixed(1));
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bmi = _calculatedBmi;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 0),

          // Overline: "Body"
          Text(
            'Body',
            style: GoogleFonts.outfit(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),

          // Title: "Your numbers, your secret."
          Text(
            'Your numbers, your secret.',
            style: GoogleFonts.barlowCondensed(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0,
              height: 38 / 34,
            ),
          ),
          const SizedBox(height: 6),

          // Subtitle: "Only used to tune your plan."
          Text(
            'Only used to tune your plan.',
            style: GoogleFonts.outfit(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.75),
            ),
          ),

          const SizedBox(height: 28),

          // Height Card
          _buildCounterCard(
            label: 'Height',
            valueText: '${widget.heightCm} cm',
            onDecrement: () {
              if (widget.heightCm > 100) {
                widget.onHeightChanged(widget.heightCm - 1);
              }
            },
            onIncrement: () {
              if (widget.heightCm < 230) {
                widget.onHeightChanged(widget.heightCm + 1);
              }
            },
          ),

          const SizedBox(height: 16),

          // Weight Card
          _buildCounterCard(
            label: 'Weight',
            valueText: '${widget.weightLb} lb',
            onDecrement: () {
              if (widget.weightLb > 60) {
                widget.onWeightChanged(widget.weightLb - 1);
              }
            },
            onIncrement: () {
              if (widget.weightLb < 450) {
                widget.onWeightChanged(widget.weightLb + 1);
              }
            },
          ),

          const SizedBox(height: 24),

          // BMI text: "BMI ≈ 22.8 just a starting point, not a verdict."
          Center(
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'BMI ≈ $bmi ',
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFE07A6E), // Gentle coral/salmon
                    ),
                  ),
                  TextSpan(
                    text: 'just a starting point, not a verdict.',
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildCounterCard({
    required String label,
    required String valueText,
    required VoidCallback onDecrement,
    required VoidCallback onIncrement,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 22.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF000000),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Minus Button
              GestureDetector(
                onTap: onDecrement,
                onLongPressStart: (_) => _startContinuousChange(onDecrement),
                onLongPressEnd: (_) => _stopContinuousChange(),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: Color(0xFF000000),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const AppIcon(
                    Icons.remove,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
              ),

              // Value Text
              Expanded(
                  child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            valueText,
                            style: GoogleFonts.barlowCondensed(
                              fontSize: 34,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF000000),
                              letterSpacing: 0,
                            ),
                          )))),

              // Plus Button
              GestureDetector(
                onTap: onIncrement,
                onLongPressStart: (_) => _startContinuousChange(onIncrement),
                onLongPressEnd: (_) => _stopContinuousChange(),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: Color(0xFF000000),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const AppIcon(
                    Icons.add,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
