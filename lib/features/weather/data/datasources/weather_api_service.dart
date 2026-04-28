import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../models/weather_model.dart';

@lazySingleton
class WeatherApiService {
  final Dio dio;

  WeatherApiService(this.dio); // 🔥 inject Dio (good practice)

  Future<WeatherModel> fetchWeather(String city) async {
    try {
      //  1. Get coordinates
      final geoResponse = await dio.get(
        'https://geocoding-api.open-meteo.com/v1/search',
        queryParameters: {'name': city, 'count': 1},
      );

      final geoData = geoResponse.data;

      if (geoData['results'] == null || (geoData['results'] as List).isEmpty) {
        throw Exception('City not found');
      }

      final firstResult = geoData['results'][0];
      final latitude = firstResult['latitude'];
      final longitude = firstResult['longitude'];

      // 🌦️ 2. Get weather
      final weatherResponse = await dio.get(
        'https://api.open-meteo.com/v1/forecast',
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'current': 'temperature_2m,wind_speed_10m,weather_code',
        },
      );

      final weatherData = weatherResponse.data;

      return WeatherModel.fromApi(
        geoResult: firstResult,
        weatherData: weatherData,
      );
    } on DioException catch (e) {
      // 🔥 Better error handling
      throw Exception(e.message ?? 'Network error');
    }
  }
}
