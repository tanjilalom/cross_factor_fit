import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/widgets/app_safe_area.dart';
import '../controllers/profile_details.dart';
import '../widgets/profile_sub_screen_header.dart';

class ProfileEditFormScreen extends ConsumerStatefulWidget {
  const ProfileEditFormScreen({super.key});
  @override
  ConsumerState<ProfileEditFormScreen> createState() =>
      _ProfileEditFormScreenState();
}

class _ProfileEditFormScreenState extends ConsumerState<ProfileEditFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name, _email, _age, _height;
  late String _gender;
  @override
  void initState() {
    super.initState();
    final p = ref.read(profileDetailsProvider);
    _name = TextEditingController(text: p.name);
    _email = TextEditingController(text: p.email);
    _age = TextEditingController(text: '${p.age}');
    _height = TextEditingController(text: '${p.heightInches}');
    _gender = p.gender;
  }

  @override
  void dispose() {
    for (final c in [_name, _email, _age, _height]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final before = ref.read(profileDetailsProvider);
    final now = DateTime.now();
    ref.read(profileDetailsProvider.notifier).state = ProfileDetails(
        name: _name.text.trim(),
        email: _email.text.trim(),
        dateOfBirth:
            DateTime(now.year - int.parse(_age.text), now.month, now.day),
        heightInches: int.parse(_height.text),
        weightPounds: before.weightPounds,
        gender: _gender);
    context.canPop() ? context.pop() : context.go('/profile/edit');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
          illustration: true,
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
                figmaHorizontalInset(context), 24),
            child: Form(
                key: _formKey,
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProfileSubScreenHeader(
                          title: 'Profile Edit', onBack: _save),
                      const SizedBox(height: 24),
                      _field('Full name', _name,
                          validator: (v) => v == null || v.trim().isEmpty
                              ? 'Enter your name'
                              : null),
                      const SizedBox(height: 24),
                      _field('Email', _email,
                          keyboard: TextInputType.emailAddress,
                          validator: (v) =>
                              RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
                                      .hasMatch(v ?? '')
                                  ? null
                                  : 'Enter a valid email'),
                      const SizedBox(height: 24),
                      Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                                child: _field('Age', _age,
                                    keyboard: TextInputType.number,
                                    validator: (v) {
                              final n = int.tryParse(v ?? '');
                              return n == null || n < 13 || n > 120
                                  ? 'Enter 13–120 years'
                                  : null;
                            })),
                            const SizedBox(width: 12),
                            Expanded(
                                child: _field('Height (in)', _height,
                                    keyboard: TextInputType.number,
                                    validator: (v) {
                              final n = int.tryParse(v ?? '');
                              return n == null || n < 24 || n > 108
                                  ? 'Enter 24–108 inches'
                                  : null;
                            })),
                          ]),
                      const SizedBox(height: 24),
                      Text('Sex',
                          style: GoogleFonts.outfit(
                              fontSize: 12, height: 1.5, color: Colors.white)),
                      const SizedBox(height: 8),
                      Container(
                          height: 52,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                              color: const Color(0xFF222222),
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0x408D8D8D))),
                          child: Row(
                              children: ['Male', 'Female']
                                  .map((v) => Expanded(
                                      child: GestureDetector(
                                          onTap: () =>
                                              setState(() => _gender = v),
                                          child: Container(
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                                color: _gender == v
                                                    ? Colors.white
                                                    : Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Text(v,
                                                style: GoogleFonts.outfit(
                                                    fontSize: 16,
                                                    height: 1.5,
                                                    color: _gender == v
                                                        ? Colors.black
                                                        : Colors.white)),
                                          ))))
                                  .toList())),
                      const SizedBox(height: 12),
                      Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              color: const Color(0xFF222222),
                              borderRadius: BorderRadius.circular(16)),
                          child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const AppIcon(Icons.info_outline,
                                    color: Color(0xFFD9D9D9), size: 16),
                                const SizedBox(width: 8),
                                Expanded(
                                    child: Text(
                                        'Saving will recalculate your calorie and macro targets.',
                                        style: GoogleFonts.outfit(
                                            fontSize: 14,
                                            height: 20 / 14,
                                            color: const Color(0xFFD9D9D9)))),
                              ])),
                    ])),
          )));
  Widget _field(String label, TextEditingController controller,
          {TextInputType keyboard = TextInputType.text,
          String? Function(String?)? validator}) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: GoogleFonts.outfit(
                fontSize: 12, height: 1.5, color: Colors.white)),
        const SizedBox(height: 8),
        TextFormField(
            key: ValueKey(label),
            controller: controller,
            keyboardType: keyboard,
            validator: validator,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _save(),
            style: GoogleFonts.outfit(
                fontSize: 16, height: 1.5, color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF222222),
              isDense: true,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0x408D8D8D))),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0x408D8D8D))),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0x80F7F7F7))),
            )),
      ]);
}
