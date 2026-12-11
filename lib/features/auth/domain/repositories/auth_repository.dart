import '../models/user_account.dart';

abstract class AuthRepository {
  Future<UserAccount?> getCurrentUser();
  Future<UserAccount> signInWithEmailPassword(String email, String password);
  Future<UserAccount> signUpWithEmailPassword(String email, String password);
  Future<void> sendPasswordReset(String email);
  Future<void> signOut();
  Future<void> deleteAccount();
}
