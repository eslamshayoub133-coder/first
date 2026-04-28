import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.authenticated(String email) = _Authenticated;
  const factory AuthState.unauthenticated() = _Unauthenticated;
  const factory AuthState.verificationEmailSent() = _VerificationEmailSent;
  const factory AuthState.emailVerified() = _EmailVerified;
  const factory AuthState.emailNotVerified() = _EmailNotVerified;
  const factory AuthState.error(String message) = _Error;
}
