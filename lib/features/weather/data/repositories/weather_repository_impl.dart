import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_stage_2_test/features/weather/domain/repository/weather_repository.dart';

import '../datasources/weather_api_service.dart';
import '../models/weather_model.dart';

@LazySingleton(as: WeatherRepository)
class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherApiService apiService;
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  WeatherRepositoryImpl(this.apiService, this.firestore, this.auth);
  @override
  Future<WeatherModel> getWeather(String city) async {
    return await apiService.fetchWeather(city);
  }

  @override
  Future<List<String>> getSavedCities() async {
    final user = auth.currentUser;
    if (user == null) return [];

    final doc = await firestore.collection('users').doc(user.uid).get();

    if (!doc.exists) return [];

    final data = doc.data();
    if (data == null) return [];

    final cities = data['savedCities'] as List<dynamic>? ?? [];
    return cities.cast<String>();
  }

  @override
  Future<bool> saveCity(String city) async {
    final user = auth.currentUser;
    if (user == null) throw Exception('No logged in user');

    final docRef = firestore.collection('users').doc(user.uid);

    final doc = await docRef.get();
    final data = doc.data();
    final currentCities = (data?['savedCities'] as List<dynamic>? ?? [])
        .cast<String>();

    final normalizedCity = city.trim();
    if (normalizedCity.isEmpty) return false;

    final alreadyExists = currentCities.any(
      (c) => c.toLowerCase() == normalizedCity.toLowerCase(),
    );

    if (alreadyExists) return false;

    currentCities.add(normalizedCity);

    await docRef.set({'savedCities': currentCities}, SetOptions(merge: true));
    return true;
  }

  @override
  Future<void> removeCity(String city) async {
    final user = auth.currentUser;
    if (user == null) throw Exception('No logged in user');

    final docRef = firestore.collection('users').doc(user.uid);
    final doc = await docRef.get();

    final data = doc.data();
    final currentCities = (data?['savedCities'] as List<dynamic>? ?? [])
        .cast<String>();

    currentCities.removeWhere(
      (c) => c.toLowerCase() == city.trim().toLowerCase(),
    );

    await docRef.set({'savedCities': currentCities}, SetOptions(merge: true));
  }
}
