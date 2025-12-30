import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:greenola/Features/auth/presentation/manager/auth_provider.dart';
import 'package:greenola/Features/auth/repo/auth_repo.dart';
import 'package:greenola/Features/auth/repo/auth_repo_implementaion.dart';
import 'package:greenola/Features/profileComplete/domain/repo/profile_complete_repo.dart';
import 'package:greenola/Features/profileComplete/domain/repo/profile_complete_repo_implementaion.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/app/core/Services/apis/api_service.dart';
import 'package:greenola/app/core/Services/local_service/local_service.dart';
import 'package:greenola/app/core/utils/cache/secure_storage.dart';
import 'package:greenola/app/core/utils/cache/shared_pref.dart';
import 'package:greenola/app/core/utils/network/dio_handle.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator({
  String baseUrl = 'https://backend-dev.greenolasa.com/api/v1/mobile/',
}) async {
  // Core Services
  await _registerCoreServices();

  //Register Apis Services
  getIt.registerLazySingleton<ApiService>(() => ApiService(dio: getIt<Dio>()));

  //Register Repos
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImplementaion(apiService: getIt<ApiService>()),
  );
  getIt.registerLazySingleton<ProfileCompleteRepo>(
    () => ProfileCompleteRepoImplementaion(apiService: getIt<ApiService>()),
  );

  //Register Providers Classes

  getIt.registerLazySingleton<AuthProvider>(
    () => AuthProvider(getIt<AuthRepo>()),
  );
  getIt.registerLazySingleton<ProfileCompleteProvider>(
    () => ProfileCompleteProvider(
      profileCompleteRepo: getIt<ProfileCompleteRepo>(),
    ),
  );
  //Register Dio
  getIt.registerLazySingleton<Dio>(
    () => DioHandle(sharedPref: getIt<SharedPref>(), baseUrl: baseUrl).dio,
  );
}

Future<void> _registerCoreServices() async {
  // Shared Preferences
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  // Shared Pref Wrapper
  getIt.registerSingleton<SharedPref>(
    SharedPref(sharedPref: sharedPreferences),
  );
  // Locale Service
  getIt.registerLazySingleton<LocaleService>(
    () => LocaleService(getIt<SharedPref>()),
    //register secure storage
  );
  getIt.registerLazySingleton(() => const FlutterSecureStorage());
  // Register TokenStorage
  getIt.registerLazySingleton(
    () => SecureStorageService(getIt<FlutterSecureStorage>()),
  );
}
