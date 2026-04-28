// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WeatherModel _$WeatherModelFromJson(Map<String, dynamic> json) =>
    _WeatherModel(
      cityName: json['cityName'] as String,
      countryName: json['countryName'] as String,
      temperature: (json['temperature'] as num).toDouble(),
      windSpeed: (json['windSpeed'] as num).toDouble(),
      weatherCode: (json['weatherCode'] as num).toInt(),
      time: json['time'] as String,
    );

Map<String, dynamic> _$WeatherModelToJson(_WeatherModel instance) =>
    <String, dynamic>{
      'cityName': instance.cityName,
      'countryName': instance.countryName,
      'temperature': instance.temperature,
      'windSpeed': instance.windSpeed,
      'weatherCode': instance.weatherCode,
      'time': instance.time,
    };
