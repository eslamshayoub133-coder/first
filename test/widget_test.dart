import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_stage_2_test/features/weather/data/models/weather_model.dart';
import 'package:weather_stage_2_test/features/weather/presentation/widgets/weather_card.dart';

void main() {
  Future<void> pumpWeatherCard(
    WidgetTester tester, {
    required Size size,
    required VoidCallback onSave,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox.expand(
            child: WeatherCard(
              weather: const WeatherModel(
                cityName: 'Tripoli',
                countryName: 'Libya',
                temperature: 22.5,
                windSpeed: 14.2,
                weatherCode: 3,
                time: '2026-04-20T10:00',
              ),
              onSave: onSave,
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('WeatherCard renders weather details and save action on mobile', (
    WidgetTester tester,
  ) async {
    var saveTapped = false;

    await pumpWeatherCard(
      tester,
      size: const Size(360, 690),
      onSave: () {
        saveTapped = true;
      },
    );

    expect(find.text('Tripoli'), findsOneWidget);
    expect(find.text('22.5°C'), findsOneWidget);
    expect(find.text('Wind'), findsOneWidget);
    expect(find.text('14.2 km/h'), findsOneWidget);
    expect(find.text('Overcast'), findsWidgets);
    expect(find.text('Updated'), findsOneWidget);
    expect(find.text('Apr 20, 2026, 10:00 AM'), findsOneWidget);
    expect(find.text('Save City'), findsOneWidget);

    await tester.tap(find.text('Save City'));
    await tester.pump();

    expect(saveTapped, isTrue);
  });

  testWidgets('WeatherCard renders without overflow on wide layouts', (
    WidgetTester tester,
  ) async {
    await pumpWeatherCard(tester, size: const Size(1280, 900), onSave: () {});

    expect(find.text('Tripoli'), findsOneWidget);
    expect(find.text('Save City'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('WeatherCard renders on very narrow layouts', (
    WidgetTester tester,
  ) async {
    await pumpWeatherCard(tester, size: const Size(240, 690), onSave: () {});

    expect(find.text('Tripoli'), findsOneWidget);
    expect(find.text('Save City'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
