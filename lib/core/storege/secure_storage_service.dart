import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SecureStorageService {
  final _storage = const FlutterSecureStorage();

  Future<void> saveToken(String token) async {
    await _storage.write(key: 'token', value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: 'token');
  }

  Future<String?> getEmail() async {
    return await _storage.read(key: 'email');
  }

  Future<void> saveEmail(String email) async {
    await _storage.write(key: 'email', value: email);
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: 'token');
  }

  Future<void> deleteSession() async {
    await _storage.delete(key: 'token');
    await _storage.delete(key: 'email');
  }

  Future<void> saveCitiesJson(String citiesJson) async {
    await _storage.write(key: 'saved_cities', value: citiesJson);
  }

  Future<String?> getCitiesJson() async {
    return await _storage.read(key: 'saved_cities');
  }

  Future<void> deleteCities() async {
    await _storage.delete(key: 'saved_cities');
  }

  Future<void> saveThemeMode(String themeMode) async {
    await _storage.write(key: 'theme_mode', value: themeMode);
  }

  Future<String?> getThemeMode() async {
    return await _storage.read(key: 'theme_mode');
  }

  Future<void> saveThemePalette(String palette) async {
    await _storage.write(key: 'theme_palette', value: palette);
  }

  Future<String?> getThemePalette() async {
    return await _storage.read(key: 'theme_palette');
  }
}
