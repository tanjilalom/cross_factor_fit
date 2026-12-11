import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// Matches Figma "Modal" (Enjoying the app? - node 2221:21978) 1:1.
class RateAppModal extends StatefulWidget {
  const RateAppModal({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      useRootNavigator: true,
      builder: (_) => const RateAppModal(),
    );
  }

  @override
  State<RateAppModal> createState() => _RateAppModalState();
}

class _RateAppModalState extends State<RateAppModal> {
  int _selectedStars = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border.all(color: const Color(0xFF383838)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Enjoying the app?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) {
                  final starNum = i + 1;
                  final filled = starNum <= _selectedStars;
                  return Flexible(
                      child: GestureDetector(
                    onTap: () => setState(() => _selectedStars = starNum),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: AppIcon(
                            filled
                                ? Icons.star_rounded
                                : Icons.star_border_rounded,
                            color: const Color(0xFFD5A756),
                            size: 40,
                          )),
                    ),
                  ));
                }),
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: double.infinity,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Submit',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
