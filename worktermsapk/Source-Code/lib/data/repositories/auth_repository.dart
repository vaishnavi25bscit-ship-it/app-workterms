import 'package:workterms/data/models/user_account.dart';
import 'package:workterms/data/services/auth_service.dart';

export 'package:workterms/data/services/auth_service.dart' show AuthException;

/// Contract for local account and session operations.
///
/// Presentation/state code depends on this abstraction rather than on the
/// concrete [AuthService] storage implementation.
abstract interface class AuthRepository {
  Future<UserAccount> register({
    required String name,
    required String email,
    required String password,
  });

  Future<UserAccount> login({
    required String email,
    required String password,
  });

  UserAccount? currentUser();

  Future<UserAccount> updateProfile({
    required String userId,
    required String name,
    required String email,
  });

  Future<void> logout();
}

/// Offline implementation backed by [AuthService] and `shared_preferences`.
class LocalAuthRepository implements AuthRepository {
  const LocalAuthRepository(this._service);

  final AuthService _service;

  @override
  Future<UserAccount> register({
    required String name,
    required String email,
    required String password,
  }) =>
      _service.register(name: name, email: email, password: password);

  @override
  Future<UserAccount> login({
    required String email,
    required String password,
  }) =>
      _service.login(email: email, password: password);

  @override
  UserAccount? currentUser() => _service.currentUser();

  @override
  Future<UserAccount> updateProfile({
    required String userId,
    required String name,
    required String email,
  }) =>
      _service.updateProfile(userId: userId, name: name, email: email);

  @override
  Future<void> logout() => _service.logout();
}
