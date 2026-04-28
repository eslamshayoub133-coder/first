import 'package:weather_stage_2_test/features/auth/data/models/session_model.dart';

abstract class AuthRepository {
  Future<SessionModel> register(String email, String password);

  Future<SessionModel> login(String email, String password);

  Future<SessionModel?> getSavedSession();

  Future<void> sendEmailVerification();

  Future<bool> isEmailVerified();

  Future<void> logout();
}
