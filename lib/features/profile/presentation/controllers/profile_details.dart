import 'package:flutter_riverpod/flutter_riverpod.dart';

final macroTargetsProvider = StateProvider<List<int>>((ref) => [20, 25, 55]);

/// Editable UI state; account synchronization belongs to the repository layer.
final profileDetailsProvider = StateProvider<ProfileDetails>((ref) {
  return ProfileDetails(
    name: 'Ayaan Rahman',
    email: 'ayaan@mail.com',
    dateOfBirth: DateTime(1998, 4, 12),
    heightInches: 70,
    weightPounds: 172,
    gender: 'Male',
  );
});

class ProfileDetails {
  const ProfileDetails(
      {required this.name,
      required this.email,
      required this.dateOfBirth,
      required this.heightInches,
      required this.weightPounds,
      required this.gender});

  final String name;
  final String email;
  final DateTime dateOfBirth;
  final int heightInches;
  final double weightPounds;
  final String gender;

  int get age {
    final now = DateTime.now();
    final birthdayPending = now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day);
    return now.year - dateOfBirth.year - (birthdayPending ? 1 : 0);
  }
}
