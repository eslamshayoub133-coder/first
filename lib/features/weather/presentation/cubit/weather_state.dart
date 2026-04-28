import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/weather_model.dart';

part 'weather_state.freezed.dart';

@freezed
sealed class WeatherState with _$WeatherState {
  const factory WeatherState.initial({@Default([]) List<String> savedCities}) =
      _Initial;

  const factory WeatherState.loading({@Default([]) List<String> savedCities}) =
      _Loading;

  const factory WeatherState.loaded(
    WeatherModel weather, {
    @Default([]) List<String> savedCities,
  }) = _Loaded;

  const factory WeatherState.error(
    String message, {
    @Default([]) List<String> savedCities,
  }) = _Error;
}
