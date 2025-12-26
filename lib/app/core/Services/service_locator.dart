import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:greenola/Features/auth/presentation/manager/auth_provider.dart';
import 'package:greenola/app/core/Services/apis/api_service.dart';
import 'package:greenola/app/core/utils/cache/shared_pref.dart';
import 'package:greenola/app/core/utils/helper/shared_pref_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator({
  String baseUrl = 'https://backend-dev.greenolasa.com/api/v1/mobile/',
}) async {
  //Register Dio
  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio(BaseOptions(baseUrl: baseUrl));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final lang =
              getIt<SharedPref>().getString(SharedPrefKeys.lang) ?? 'en';
          options.headers['Accept-Language'] = lang;
          return handler.next(options);
        },
      ),
    );
    dio.interceptors.add(LogInterceptor(requestBody: true));
    return dio;
  });
  //Register Apis Services
  getIt.registerLazySingleton<ApiService>(() => ApiService(dio: getIt<Dio>()));
  //Register Providers Classes
  getIt.registerLazySingleton<AuthProvider>(() => AuthProvider());
  // Shared Preferences
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  getIt.registerSingleton<SharedPref>(
    SharedPref(sharedPref: sharedPreferences),
  );
}
