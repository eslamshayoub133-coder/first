import 'package:weather_stage_2_test/features/weather/data/models/weather_model.dart';

abstract class WeatherRepository {
  Future<WeatherModel> getWeather(String city);

  Future<List<String>> getSavedCities();

  Future<bool> saveCity(String city);

  Future<void> removeCity(String city);
}
