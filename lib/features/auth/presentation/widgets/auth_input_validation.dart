import 'package:flutter/material.dart';

bool validateAuthInput(
  BuildContext context, {
  required String email,
  String? password,
}) {
  String? message;
  if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email.trim())) {
    message = 'Enter a valid email address.';
  } else if (password != null && password.length < 8) {
    message = 'Enter a password with at least 8 characters.';
  }
  if (message == null) return true;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
  return false;
}
