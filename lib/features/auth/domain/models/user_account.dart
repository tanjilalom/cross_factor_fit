class UserAccount {
  final String id;
  final String email;
  final String nickname;
  final bool isPremium;

  const UserAccount({
    required this.id,
    required this.email,
    required this.nickname,
    this.isPremium = false,
  });
}
