import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:greenola/app/core/utils/cache/shared_pref.dart';
import 'package:greenola/app/core/utils/helper/shared_pref_keys.dart';

class DioHandle {
  final SharedPref sharedPref;
  final String baseUrl;

  DioHandle({required this.sharedPref, required this.baseUrl});

  Dio get dio {
    final dio = Dio(BaseOptions(baseUrl: baseUrl));

    // Interceptors للـ headers
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final lang = sharedPref.getString(SharedPrefKeys.lang) ?? 'en';
          options.headers.addAll({
            'lang': lang,
            'x-api-key': dotenv.env['x-api-key'] ?? '',
          });
          return handler.next(options);
        },
      ),
    );

    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: true,
        ),
      );
    }

    return dio;
  }
}
