import '../../../../core/widgets/figma_icon.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/widgets/app_safe_area.dart';
import '../../../../core/widgets/language_selector_pill.dart';
import '../../../../core/widgets/sneaker_outline_painter.dart';
import 'auth_screen_body.dart';

/// Shared geometry from the four developer-ready authentication frames.
class AuthVisualFrame extends StatelessWidget {
  const AuthVisualFrame({
    super.key,
    required this.overline,
    required this.title,
    required this.subtitle,
    required this.content,
    required this.action,
    required this.onAction,
    required this.onBack,
    required this.language,
    required this.onLanguageChanged,
    this.subtitleGap = 8,
  });

  final String overline, title, subtitle, action, language;
  final Widget content;
  final VoidCallback? onAction;
  final VoidCallback onBack;
  final ValueChanged<String> onLanguageChanged;
  final double subtitleGap;

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.black,
        body: AppSafeArea(
          child: Stack(children: [
            const SneakerBackgroundGraphic(),
            AuthScreenBody(children: [
              const SizedBox(height: 22),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                InkWell(
                  onTap: onBack,
                  customBorder: const CircleBorder(),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                        color: Color(0xFFD9D9D9), shape: BoxShape.circle),
                    child: const Center(child: FigmaIcon('chevron_left')),
                  ),
                ),
                LanguageSelectorPill(
                  currentLanguage: language,
                  onLanguageChanged: onLanguageChanged,
                ),
              ]),
              const SizedBox(height: 24),
              Text(overline,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 14,
                    height: 20 / 14,
                    fontWeight: FontWeight.w500,
                  )),
              Text(title,
                  style: GoogleFonts.barlowCondensed(
                    color: Colors.white,
                    fontSize: 34,
                    height: 38 / 34,
                    fontWeight: FontWeight.w700,
                  )),
              SizedBox(height: subtitleGap),
              Text(subtitle,
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFF7F7F7),
                    fontSize: 16,
                    height: 1.5,
                  )),
              content,
              const Spacer(),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: onAction,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(0, 52),
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    textStyle: GoogleFonts.outfit(
                        fontSize: 16, height: 1.5, fontWeight: FontWeight.w500),
                  ),
                  child: Text(action),
                ),
              ),
              const SizedBox(height: 1),
            ]),
          ]),
        ),
      );
}

class AuthVisualField extends StatefulWidget {
  const AuthVisualField(
      {super.key,
      required this.label,
      required this.hint,
      required this.controller,
      this.obscure = false,
      this.onChanged,
      this.keyboard = TextInputType.text});
  final String label, hint;
  final TextEditingController controller;
  final bool obscure;
  final ValueChanged<String>? onChanged;
  final TextInputType keyboard;

  @override
  State<AuthVisualField> createState() => _AuthVisualFieldState();
}

class _AuthVisualFieldState extends State<AuthVisualField> {
  bool _showPassword = false;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.label,
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 14,
                  height: 20 / 14,
                  fontWeight: FontWeight.w500)),
          const SizedBox(height: 12),
          ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 42),
              child: TextField(
                controller: widget.controller,
                keyboardType: widget.keyboard,
                obscureText: widget.obscure && !_showPassword,
                onChanged: widget.onChanged,
                cursorColor: Colors.black,
                style: GoogleFonts.outfit(
                    color: Colors.black,
                    fontSize: 16,
                    height: 1.5,
                    fontWeight: FontWeight.w500),
                decoration: InputDecoration(
                  hintText: widget.hint,
                  suffixIcon: widget.obscure
                      ? IconButton(
                          tooltip:
                              _showPassword ? 'Hide password' : 'Show password',
                          onPressed: () =>
                              setState(() => _showPassword = !_showPassword),
                          icon: Icon(
                            _showPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: Colors.black87,
                          ),
                        )
                      : null,
                  hintStyle: GoogleFonts.outfit(
                      color: Colors.black,
                      fontSize: 16,
                      height: 1.5,
                      fontWeight: FontWeight.w500),
                  filled: true,
                  fillColor: Colors.white,
                  isDense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none),
                ),
              )),
        ],
      );
}

class AuthStrengthBars extends StatelessWidget {
  const AuthStrengthBars({super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Row(children: [
          for (var i = 0; i < 3; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(
                child: Container(
              height: 8,
              decoration: BoxDecoration(
                color: const [
                  Color(0xFFD4756F),
                  Color(0xFFD4A95B),
                  Color(0xFF86B89A)
                ][i],
                borderRadius: BorderRadius.circular(100),
              ),
            )),
          ],
        ]),
      );
}
