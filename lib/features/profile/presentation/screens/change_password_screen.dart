import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/profile_sub_screen_header.dart';

/// Matches Figma "Assessment" (Change Password - node 2221:23227) 1:1.
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final Set<TextEditingController> _visibleFields = {};

  void _submit() {
    final password = _newCtrl.text;
    final valid = password.length >= 8 &&
        password.contains(RegExp(r'[A-Z]')) &&
        password.contains(RegExp(r'[0-9]')) &&
        password.contains(RegExp(r'[^a-zA-Z0-9]'));
    final message = _currentCtrl.text.isEmpty
        ? 'Enter your current password.'
        : !valid
            ? 'Your new password must meet all four requirements.'
            : password != _confirmCtrl.text
                ? 'The new passwords do not match.'
                : 'Password updates are currently unavailable. Please try again later.';
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  final _currentCtrl = TextEditingController();
  final _newCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        illustration: true,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
              figmaHorizontalInset(context), 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ProfileSubScreenHeader(title: 'Change Password'),
              const SizedBox(height: 16),

              const Text(
                "Choose a strong password you don't use anywhere\nelse.",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'Current password',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 10),
              _buildPasswordField(_currentCtrl),
              const SizedBox(height: 12),

              GestureDetector(
                onTap: () => context.push('/reset-password'),
                child: const Text(
                  'Forgot password?',
                  style: TextStyle(
                    color: Color(0xFFD4756F),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              const Text(
                'New password',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 10),
              _buildPasswordField(_newCtrl),
              const SizedBox(height: 12),

              // Password requirements box
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFF383838)),
                ),
                child: const Column(
                  children: [
                    _PasswordRuleRow('At least 8 characters'),
                    SizedBox(height: 14),
                    _PasswordRuleRow('One uppercase letter'),
                    SizedBox(height: 14),
                    _PasswordRuleRow('One number'),
                    SizedBox(height: 14),
                    _PasswordRuleRow('One symbol'),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'Confirm new password',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 10),
              _buildPasswordField(_confirmCtrl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField(TextEditingController ctrl) {
    return Container(
      height: 58,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF3A3A3A)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: ctrl,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              obscureText: !_visibleFields.contains(ctrl),
              enableSuggestions: false,
              autocorrect: false,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                letterSpacing: 3,
              ),
              decoration: const InputDecoration(border: InputBorder.none),
            ),
          ),
          IconButton(
            tooltip: _visibleFields.contains(ctrl)
                ? 'Hide password'
                : 'Show password',
            onPressed: () => setState(() {
              if (!_visibleFields.add(ctrl)) _visibleFields.remove(ctrl);
            }),
            icon: AppIcon(
                _visibleFields.contains(ctrl)
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: const Color(0xFFD0D0D0),
                size: 20),
          ),
        ],
      ),
    );
  }
}

class _PasswordRuleRow extends StatelessWidget {
  final String text;

  const _PasswordRuleRow(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF555555)),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
            child: Text(
          text,
          style: const TextStyle(
            color: Color(0xFF8EA1B2),
            fontSize: 14,
          ),
        )),
      ],
    );
  }
}
