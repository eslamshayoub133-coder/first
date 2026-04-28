import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_stage_2_test/features/weather/domain/repository/weather_repository.dart';
import 'weather_state.dart';

class SaveCityResult {
  final bool isSuccess;
  final String message;

  const SaveCityResult._({required this.isSuccess, required this.message});

  const SaveCityResult.success(String city)
    : this._(isSuccess: true, message: '$city saved successfully');

  const SaveCityResult.duplicate(String city)
    : this._(
        isSuccess: false,
        message: '$city is already in your saved cities',
      );

  const SaveCityResult.error(String message)
    : this._(isSuccess: false, message: message);
}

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

  Future<SaveCityResult> saveCurrentCity(String city) async {
    try {
      final saved = await weatherRepository.saveCity(city);
      await loadSavedCities();
      return saved
          ? SaveCityResult.success(city)
          : SaveCityResult.duplicate(city);
    } catch (e) {
      emit(
        WeatherState.error(e.toString(), savedCities: _currentSavedCities()),
      );
      return SaveCityResult.error(e.toString());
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
