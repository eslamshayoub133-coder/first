import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather_stage_2_test/app/router.dart';
import 'package:weather_stage_2_test/features/theme/presentation/theme_cubit.dart';
import 'package:weather_stage_2_test/features/theme/presentation/theme_state.dart';
import 'package:weather_stage_2_test/core/di/injection.dart';
import 'package:weather_stage_2_test/core/theme/app_theme.dart';
import 'package:weather_stage_2_test/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:weather_stage_2_test/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:weather_stage_2_test/features/weather/presentation/cubit/weather_cubit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:weather_stage_2_test/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  configureDependencies();
  runApp(const MyApp());
  print(' App started successfully');
  print(' App started successfully');
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => getIt<SplashCubit>()),
            BlocProvider(create: (_) => getIt<AuthCubit>()),
            BlocProvider(create: (_) => getIt<WeatherCubit>()),
            BlocProvider(create: (_) => getIt<ThemeCubit>()..loadTheme()),
          ],
          child: BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, state) {
              return MaterialApp.router(
                debugShowCheckedModeBanner: false,
                routerConfig: AppRouter.router,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: state.themeMode,
              );
            },
          ),
        );
      },
    );
  }
}
