import 'package:freezed_annotation/freezed_annotation.dart';
part 'weather_model.freezed.dart';
part 'weather_model.g.dart';

@freezed
sealed class WeatherModel with _$WeatherModel {
  const factory WeatherModel({
    required String cityName,
    required String countryName,
    required double temperature,
    required double windSpeed,
    required int weatherCode,
    required String time,
  }) = _WeatherModel;

  factory WeatherModel.fromJson(Map<String, dynamic> json) =>
      _$WeatherModelFromJson(json);
  factory WeatherModel.fromApi({
    required Map<String, dynamic> geoResult,
    required Map<String, dynamic> weatherData,
  }) {
    final current = weatherData['current'];

    return WeatherModel(
      cityName: geoResult['name'] as String,
      countryName: geoResult['country'] as String,
      temperature: (current['temperature_2m'] as num).toDouble(),
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
      weatherCode: current['weather_code'] as int,
      time: current['time'] as String,
    );
  }
}
