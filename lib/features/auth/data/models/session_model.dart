import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_model.freezed.dart';

@freezed
sealed class SessionModel with _$SessionModel {
  const factory SessionModel({required String token, required String email}) =
      _SessionModel;
}
