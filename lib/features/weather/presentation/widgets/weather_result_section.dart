import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../cubit/weather_cubit.dart';
import '../cubit/weather_state.dart';
import 'weather_card.dart';

class WeatherResultSection extends StatelessWidget {
  final Future<SaveCityResult> Function(String city) onSave;

  const WeatherResultSection({super.key, required this.onSave});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherCubit, WeatherState>(
      builder: (context, state) {
        return state.when(
          initial: (_) {
            return const Center(child: Text('Search for a city'));
          },

          loading: (_) {
            return const Center(child: CircularProgressIndicator());
          },

          loaded: (weather, _) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: WeatherCard(
                weather: weather,
                onSave: () async {
                  final result = await onSave(weather.cityName);

                  if (!context.mounted) return;

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(result.message)));
                },
              ),
            );
          },

          error: (message, _) {
            return Center(child: Text(message, textAlign: TextAlign.center));
          },
        );
      },
    );
  }
}
