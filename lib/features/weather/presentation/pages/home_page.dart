import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:weather_stage_2_test/app/router.dart';
import 'package:weather_stage_2_test/features/theme/presentation/theme_cubit.dart';
import 'package:weather_stage_2_test/features/weather/presentation/widgets/city_search_field.dart';
import 'package:weather_stage_2_test/features/weather/presentation/widgets/hom_appBar.dart';
import 'package:weather_stage_2_test/features/weather/presentation/widgets/saved_cities_section.dart';
import 'package:weather_stage_2_test/features/weather/presentation/widgets/weather_result_section.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../cubit/weather_cubit.dart';
import '../cubit/weather_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController cityController = TextEditingController();

  void _searchCity() {
    context.read<WeatherCubit>().getWeather(cityController.text);
  }

  void _selectSavedCity(String city) {
    cityController.text = city;
    context.read<WeatherCubit>().getWeather(city);
  }

  void _deleteSavedCity(String city) {
    context.read<WeatherCubit>().removeSavedCity(city);
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () async {
      await _showWelcomeMessage();
      if (!mounted) return;

      await context.read<WeatherCubit>().loadSavedCities();
    });
  }

  Future<void> _showWelcomeMessage() async {
    final session = await context.read<AuthCubit>().getSavedSession();

    if (!mounted) return;

    if (session != null) {
      final nameFromEmail = session.email.split('@').first;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Hello $nameFromEmail 👋')));
    }
  }

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        state.whenOrNull(
          unauthenticated: () {
            context.go(AppRouter.login);
          },
        );
      },
      child: Scaffold(
        appBar: HomeAppBar(
          onLogout: () {
            context.read<WeatherCubit>().reset();
            context.read<AuthCubit>().logout();
          },
          onToggleTheme: () {
            context.read<ThemeCubit>().toggleTheme();
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: BlocBuilder<WeatherCubit, WeatherState>(
            builder: (context, state) {
              final savedCities = state.when(
                initial: (savedCities) => savedCities,
                loading: (savedCities) => savedCities,
                loaded: (_, savedCities) => savedCities,
                error: (_, savedCities) => savedCities,
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CitySearchField(
                    controller: cityController,
                    onSearch: () => _searchCity(),
                  ),
                  const SizedBox(height: 16),

                  SavedCitiesSection(
                    savedCities: savedCities,
                    onCityTap: _selectSavedCity,
                    onDelete: _deleteSavedCity,
                  ),

                  Expanded(
                    child: WeatherResultSection(
                      onSave: (city) async {
                        await context.read<WeatherCubit>().saveCurrentCity(
                          city,
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
