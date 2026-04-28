import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_stage_2_test/features/weather/data/models/weather_model.dart';
import 'package:weather_stage_2_test/features/weather/presentation/widgets/weather_card.dart';

void main() {
  testWidgets('WeatherCard renders weather details and save action', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 690);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    var saveTapped = false;

    const weather = WeatherModel(
      cityName: 'Tripoli',
      countryName: 'Libya',
      temperature: 22.5,
      windSpeed: 14.2,
      weatherCode: 3,
      time: '2026-04-20T10:00',
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            home: Scaffold(
              body: WeatherCard(
                weather: weather,
                onSave: () {
                  saveTapped = true;
                },
              ),
            ),
          );
        },
      ),
    );

    expect(find.text('Tripoli'), findsOneWidget);
    expect(find.text('22.5°C'), findsOneWidget);
    expect(find.text('Wind Speed: 14.2 km/h'), findsOneWidget);
    expect(find.text('Weather Code: 3'), findsOneWidget);
    expect(find.text('Time: 2026-04-20T10:00'), findsOneWidget);
    expect(find.text('Save City'), findsOneWidget);

    await tester.tap(find.text('Save City'));
    await tester.pump();

    expect(saveTapped, isTrue);
  });
}
