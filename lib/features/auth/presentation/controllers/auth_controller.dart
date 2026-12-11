import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/user_account.dart';

final authStateProvider =
    StateNotifierProvider<AuthController, AsyncValue<UserAccount?>>((ref) {
  return AuthController(ref);
});

class AuthController extends StateNotifier<AsyncValue<UserAccount?>> {
  final Ref ref;

  AuthController(this.ref) : super(const AsyncValue.data(null));

  Future<void> signIn(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      // Implement repository call
      state = AsyncValue.data(UserAccount(
        id: 'usr_mock_1',
        email: email,
        nickname: 'Papa Bear',
      ));
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> signOut() async {
    state = const AsyncValue.data(null);
  }
}
