import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_stage_2_test/core/storege/secure_storage_service.dart';
import 'package:weather_stage_2_test/features/auth/domain/repository/auth_repositories.dart';

import '../models/session_model.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final SecureStorageService _secureStorageService;

  AuthRepositoryImpl(this._firebaseAuth, this._secureStorageService);

  @override
  Future<SessionModel> register(String email, String password) async {
    final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = userCredential.user;

    if (user == null) {
      throw Exception('Registration failed');
    }

    await user.sendEmailVerification();

    return SessionModel(token: user.uid, email: user.email ?? email);
  }

  @override
  Future<SessionModel> login(String email, String password) async {
    final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = userCredential.user;

    if (user == null) {
      throw Exception('Login failed');
    }

    await user.reload();
    final refreshedUser = _firebaseAuth.currentUser ?? user;
    final session = SessionModel(
      token: refreshedUser.uid,
      email: refreshedUser.email ?? email,
    );

    if (refreshedUser.emailVerified) {
      return _saveSession(refreshedUser, fallbackEmail: email);
    }

    return session;
  }

  @override
  Future<SessionModel?> getSavedSession() async {
    final savedToken = await _secureStorageService.getToken();
    final savedEmail = await _secureStorageService.getEmail();

    if (savedToken != null && savedEmail != null) {
      return SessionModel(token: savedToken, email: savedEmail);
    }

    final user = _firebaseAuth.currentUser;

    if (user == null) return null;

    return SessionModel(token: user.uid, email: user.email ?? '');
  }

  @override
  Future<void> sendEmailVerification() async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      throw Exception('No logged in user');
    }

    await user.sendEmailVerification();
  }

  @override
  Future<bool> isEmailVerified() async {
    final user = _firebaseAuth.currentUser;

    if (user == null) return false;

    await user.reload();
    final refreshedUser = _firebaseAuth.currentUser;

    return refreshedUser?.emailVerified ?? false;
  }

  @override
  Future<void> logout() async {
    await _firebaseAuth.signOut();
    await _secureStorageService.deleteSession();
  }

  Future<SessionModel> _saveSession(
    User user, {
    String fallbackEmail = '',
  }) async {
    final token = await user.getIdToken() ?? user.uid;
    final email = user.email ?? fallbackEmail;
    final session = SessionModel(token: token, email: email);

    await _secureStorageService.saveToken(session.token);
    await _secureStorageService.saveEmail(session.email);

    return session;
  }
}
