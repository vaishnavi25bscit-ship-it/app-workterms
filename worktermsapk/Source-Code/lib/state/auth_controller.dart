import 'package:flutter/foundation.dart';

import 'package:workterms/data/models/user_account.dart';
import 'package:workterms/data/repositories/auth_repository.dart';

/// Exposes authentication state to the widget tree.
class AuthController extends ChangeNotifier {
  AuthController(this._repository) : _user = _repository.currentUser();

  final AuthRepository _repository;

  UserAccount? _user;
  bool _busy = false;
  String? _error;

  UserAccount? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get busy => _busy;
  String? get error => _error;

  Future<bool> login({required String email, required String password}) async {
    _setBusy(true);
    try {
      _user = await _repository.login(email: email, password: password);
      _error = null;
      return true;
    } on AuthException catch (e) {
      _error = e.message;
      return false;
    } catch (_) {
      _error = 'Something went wrong while signing in. Please try again.';
      return false;
    } finally {
      _setBusy(false);
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _setBusy(true);
    try {
      _user = await _repository.register(
        name: name,
        email: email,
        password: password,
      );
      _error = null;
      return true;
    } on AuthException catch (e) {
      _error = e.message;
      return false;
    } catch (_) {
      _error = 'Something went wrong while creating your account. Please try again.';
      return false;
    } finally {
      _setBusy(false);
    }
  }

  /// Updates the signed-in learner's name and email.
  Future<bool> updateProfile({
    required String name,
    required String email,
  }) async {
    final UserAccount? current = _user;
    if (current == null) return false;
    _setBusy(true);
    try {
      _user = await _repository.updateProfile(
        userId: current.id,
        name: name,
        email: email,
      );
      _error = null;
      return true;
    } on AuthException catch (e) {
      _error = e.message;
      return false;
    } catch (_) {
      _error = 'We could not update your profile. Please try again.';
      return false;
    } finally {
      _setBusy(false);
    }
  }

  Future<void> logout() async {
    await _repository.logout();
    _user = null;
    _error = null;
    notifyListeners();
  }

  void clearError() {
    if (_error == null) return;
    _error = null;
    notifyListeners();
  }

  void _setBusy(bool value) {
    _busy = value;
    notifyListeners();
  }
}
