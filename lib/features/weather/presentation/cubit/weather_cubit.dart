import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_stage_2_test/features/weather/domain/repository/weather_repository.dart';
import 'weather_state.dart';

@injectable
class WeatherCubit extends Cubit<WeatherState> {
  final WeatherRepository weatherRepository;

  WeatherCubit(this.weatherRepository) : super(const WeatherState.initial());

  List<String> _currentSavedCities() {
    return state.when(
      initial: (savedCities) => savedCities,
      loading: (savedCities) => savedCities,
      loaded: (_, savedCities) => savedCities,
      error: (_, savedCities) => savedCities,
    );
  }

  void reset() {
    emit(const WeatherState.initial(savedCities: []));
  }

  Future<void> loadSavedCities() async {
    try {
      final cities = await weatherRepository.getSavedCities();

      state.when(
        initial: (_) => emit(WeatherState.initial(savedCities: cities)),
        loading: (_) => emit(WeatherState.loading(savedCities: cities)),
        loaded: (weather, _) =>
            emit(WeatherState.loaded(weather, savedCities: cities)),
        error: (message, _) =>
            emit(WeatherState.error(message, savedCities: cities)),
      );
    } catch (e) {
      emit(WeatherState.error(e.toString(), savedCities: const []));
    }
  }

  Future<void> getWeather(String city) async {
    if (city.trim().isEmpty) return;

    final currentSavedCities = _currentSavedCities();

    emit(WeatherState.loading(savedCities: currentSavedCities));

    try {
      final weather = await weatherRepository.getWeather(city);
      emit(WeatherState.loaded(weather, savedCities: currentSavedCities));
    } catch (e) {
      emit(WeatherState.error(e.toString(), savedCities: currentSavedCities));
    }
  }

  Future<void> saveCurrentCity(String city) async {
    try {
      await weatherRepository.saveCity(city);
      await loadSavedCities();
    } catch (e) {
      emit(
        WeatherState.error(e.toString(), savedCities: _currentSavedCities()),
      );
    }
  }

  Future<void> removeSavedCity(String city) async {
    try {
      await weatherRepository.removeCity(city);
      await loadSavedCities();
    } catch (e) {
      emit(
        WeatherState.error(e.toString(), savedCities: _currentSavedCities()),
      );
    }
  }
}
