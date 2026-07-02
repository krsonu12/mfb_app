import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/dio_client.dart';
import '../storage/preferences_service.dart';
import '../storage/secure_storage_service.dart';
import '../theme/bloc/theme_bloc.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/check_auth_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/schemes/data/datasources/scheme_remote_datasource.dart';
import '../../features/schemes/data/repositories/scheme_repository_impl.dart';
import '../../features/schemes/domain/repositories/scheme_repository.dart';
import '../../features/schemes/domain/usecases/get_schemes_usecase.dart';
import '../../features/schemes/domain/usecases/get_scheme_detail_usecase.dart';
import '../../features/schemes/presentation/bloc/scheme_list/scheme_list_bloc.dart';
import '../../features/schemes/presentation/bloc/scheme_detail/scheme_detail_bloc.dart';

final GetIt sl = GetIt.instance;

Future<void> configureDependencies() async {
  // --- External ---
  final sharedPrefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPrefs);
  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    ),
  );
  sl.registerLazySingleton<Dio>(() => DioClient.createDio());

  // --- Core Services ---
  sl.registerLazySingleton<PreferencesService>(
    () => PreferencesService(sl<SharedPreferences>()),
  );
  sl.registerLazySingleton<SecureStorageService>(
    () => SecureStorageService(sl<FlutterSecureStorage>()),
  );

  // --- Theme ---
  sl.registerFactory<ThemeBloc>(() => ThemeBloc(sl<PreferencesService>()));

  // --- Auth ---
  sl.registerLazySingleton<AuthLocalDatasource>(
    () => AuthLocalDatasourceImpl(sl<SecureStorageService>()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthLocalDatasource>()),
  );
  sl.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<CheckAuthUseCase>(
    () => CheckAuthUseCase(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(sl<AuthRepository>()),
  );
  sl.registerFactory<AuthBloc>(
    () => AuthBloc(
      loginUseCase: sl<LoginUseCase>(),
      checkAuthUseCase: sl<CheckAuthUseCase>(),
      logoutUseCase: sl<LogoutUseCase>(),
    ),
  );

  // --- Schemes ---
  sl.registerLazySingleton<SchemeRemoteDatasource>(
    () => SchemeRemoteDatasourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<SchemeRepository>(
    () => SchemeRepositoryImpl(sl<SchemeRemoteDatasource>()),
  );
  sl.registerLazySingleton<GetSchemesUseCase>(
    () => GetSchemesUseCase(sl<SchemeRepository>()),
  );
  sl.registerLazySingleton<GetSchemeDetailUseCase>(
    () => GetSchemeDetailUseCase(sl<SchemeRepository>()),
  );
  sl.registerFactory<SchemeListBloc>(
    () => SchemeListBloc(sl<GetSchemesUseCase>()),
  );
  sl.registerFactory<SchemeDetailBloc>(
    () => SchemeDetailBloc(sl<GetSchemeDetailUseCase>()),
  );
}
