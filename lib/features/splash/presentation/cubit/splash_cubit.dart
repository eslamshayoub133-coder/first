import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_stage_2_test/features/auth/domain/repository/auth_repositories.dart';

import 'splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@injectable
class SplashCubit extends Cubit<SplashState> {
  final AuthRepository authRepository;
  SplashCubit(this.authRepository) : super(const SplashState.checking());
  Future<void> checkSession() async {
    emit(SplashState.checking());
    final session = await authRepository.getSavedSession();

    if (session == null) {
      emit(const SplashState.unauthenticated());
      return;
    }

    try {
      if (await authRepository.isEmailVerified()) {
        emit(const SplashState.authenticated());
      } else {
        emit(const SplashState.unauthenticated());
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'network-request-failed') {
        emit(const SplashState.authenticated());
      } else {
        emit(const SplashState.unauthenticated());
      }
    } catch (e) {
      emit(const SplashState.unauthenticated());
    }
  }
}
