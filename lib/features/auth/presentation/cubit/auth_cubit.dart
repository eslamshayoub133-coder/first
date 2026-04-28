import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_stage_2_test/features/auth/domain/repository/auth_repositories.dart';
import 'auth_state.dart';
import '../../data/models/session_model.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;

  AuthCubit(this.authRepository) : super(const AuthState.initial());

  Future<void> register(String email, String password) async {
    emit(const AuthState.loading());

    try {
      await authRepository.register(email, password);
      emit(const AuthState.verificationEmailSent());
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> login(String email, String password) async {
    emit(const AuthState.loading());

    try {
      final session = await authRepository.login(email, password);
      final isVerified = await authRepository.isEmailVerified();

      if (isVerified) {
        emit(AuthState.authenticated(session.email));
      } else {
        emit(const AuthState.emailNotVerified());
      }
    } catch (e) {
      if (await _canLoginOffline(e, email)) return;

      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> checkEmailVerified() async {
    emit(const AuthState.loading());

    try {
      final isVerified = await authRepository.isEmailVerified();
      final session = await authRepository.getSavedSession();

      if (isVerified && session != null) {
        emit(AuthState.authenticated(session.email));
      } else {
        emit(const AuthState.emailNotVerified());
      }
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> resendVerificationEmail() async {
    try {
      await authRepository.sendEmailVerification();
      emit(const AuthState.verificationEmailSent());
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> logout() async {
    emit(const AuthState.loading());

    try {
      await authRepository.logout();
      emit(const AuthState.unauthenticated());
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<SessionModel?> getSavedSession() async {
    return await authRepository.getSavedSession();
  }

  Future<bool> _canLoginOffline(Object error, String email) async {
    if (error is! FirebaseAuthException ||
        error.code != 'network-request-failed') {
      return false;
    }

    final savedSession = await authRepository.getSavedSession();

    if (savedSession == null) return false;

    final savedEmail = savedSession.email.trim().toLowerCase();
    final loginEmail = email.trim().toLowerCase();

    if (savedEmail != loginEmail) return false;

    emit(AuthState.authenticated(savedSession.email));
    return true;
  }
}
