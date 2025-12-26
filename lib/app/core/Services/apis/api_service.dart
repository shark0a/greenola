import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;
  ApiService({required Dio dio}) : _dio = dio;
  Future<Map<String, dynamic>> get(
    String endPoint, {
    Map<String, dynamic>? queryParameter,
    Map<String, dynamic>? headers,
  }) async {
    var response = await _dio.get(
      endPoint,
      queryParameters: queryParameter,
      options: Options(headers: headers),
    );
    return response.data;
  }

  Future<Map<String, dynamic>> post(
    String endPoint, {
    Map<String, dynamic>? queryParameter,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? body,
  }) async {
    var response = await _dio.post(
      endPoint,
      data: body,
      queryParameters: queryParameter,
      options: Options(headers: headers),
    );
    return response.data;
  }
}
