// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:weather_stage_2_test/core/network/dio_module.dart' as _i617;
import 'package:weather_stage_2_test/core/network/firebase_module.dart'
    as _i429;
import 'package:weather_stage_2_test/core/storege/secure_storage_service.dart'
    as _i471;
import 'package:weather_stage_2_test/features/auth/data/repositories/auth_repository_impl.dart'
    as _i382;
import 'package:weather_stage_2_test/features/auth/domain/repository/auth_repositories.dart'
    as _i656;
import 'package:weather_stage_2_test/features/auth/presentation/cubit/auth_cubit.dart'
    as _i301;
import 'package:weather_stage_2_test/features/splash/presentation/cubit/splash_cubit.dart'
    as _i314;
import 'package:weather_stage_2_test/features/theme/presentation/theme_cubit.dart'
    as _i818;
import 'package:weather_stage_2_test/features/weather/data/datasources/weather_api_service.dart'
    as _i823;
import 'package:weather_stage_2_test/features/weather/data/repositories/weather_repository_impl.dart'
    as _i386;
import 'package:weather_stage_2_test/features/weather/domain/repository/weather_repository.dart'
    as _i27;
import 'package:weather_stage_2_test/features/weather/presentation/cubit/weather_cubit.dart'
    as _i1035;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    final firebaseModule = _$FirebaseModule();
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio());
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.firebaseAuth);
    gh.lazySingleton<_i974.FirebaseFirestore>(
      () => firebaseModule.firebaseFirestore,
    );
    gh.lazySingleton<_i471.SecureStorageService>(
      () => _i471.SecureStorageService(),
    );
    gh.factory<_i818.ThemeCubit>(
      () => _i818.ThemeCubit(gh<_i471.SecureStorageService>()),
    );
    gh.lazySingleton<_i656.AuthRepository>(
      () => _i382.AuthRepositoryImpl(
        gh<_i59.FirebaseAuth>(),
        gh<_i471.SecureStorageService>(),
      ),
    );
    gh.lazySingleton<_i823.WeatherApiService>(
      () => _i823.WeatherApiService(gh<_i361.Dio>()),
    );
    gh.factory<_i301.AuthCubit>(
      () => _i301.AuthCubit(gh<_i656.AuthRepository>()),
    );
    gh.factory<_i314.SplashCubit>(
      () => _i314.SplashCubit(gh<_i656.AuthRepository>()),
    );
    gh.lazySingleton<_i27.WeatherRepository>(
      () => _i386.WeatherRepositoryImpl(
        gh<_i823.WeatherApiService>(),
        gh<_i974.FirebaseFirestore>(),
        gh<_i59.FirebaseAuth>(),
      ),
    );
    gh.factory<_i1035.WeatherCubit>(
      () => _i1035.WeatherCubit(gh<_i27.WeatherRepository>()),
    );
    return this;
  }
}

class _$DioModule extends _i617.DioModule {}

class _$FirebaseModule extends _i429.FirebaseModule {}
