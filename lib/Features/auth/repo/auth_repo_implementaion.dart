import 'package:dio/dio.dart';
import 'package:greenola/Features/auth/data/models/auth_request_body_model.dart';
import 'package:greenola/Features/auth/data/models/auth_response_body_model.dart';
import 'package:greenola/Features/auth/data/models/verify_otp_request_body_model.dart';
import 'package:greenola/Features/auth/data/models/verify_otp_response_body_model.dart';
import 'package:greenola/Features/auth/repo/auth_repo.dart';
import 'package:greenola/app/core/Services/apis/api_service.dart';
import 'package:greenola/app/core/utils/error/api_error_model.dart';
import 'package:greenola/app/core/utils/helper/apis_end_point.dart';
import 'package:greenola/generated/l10n.dart';

class AuthRepoImplementaion implements AuthRepo {
  final ApiService _apiService;

  AuthRepoImplementaion({required ApiService apiService})
    : _apiService = apiService;
  @override
  @override
  Future<AuthResponseBodyModel> loginOrSignUP(AuthRequestBodyModel body) async {
    try {
      final response = await _apiService.post(
        ApisEndpoint.login.path,
        body: body.toJson(),
      );

      return AuthResponseBodyModel.fromJson(response);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw ApiError(
          statusCode: 0,
          message: S.current.checkInternetConnection,
          error: 'NETWORK_ERROR',
        );
      }

      if (e.response?.data != null) {
        throw ApiError.fromJson(e.response!.data);
      }

      throw ApiError(
        statusCode: e.response?.statusCode ?? 500,
        message: S.current.ServerError,
        error: 'DIO_UNKNOWN',
      );
    } catch (_) {
      throw ApiError(
        statusCode: 500,
        message: S.current.ServerError,
        error: 'UNKNOWN',
      );
    }
  }

  @override
  @override
  Future<VerifyOtpResponseBodyModel> verifyOtp(
    VerifyOtpRequestBodyModel body,
  ) async {
    try {
      final response = await _apiService.post(
        ApisEndpoint.verfiy.path,
        body: body.toJson(),
      );

      return VerifyOtpResponseBodyModel.fromJson(response);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw ApiError(
          statusCode: 0,
          message: S.current.checkInternetConnection,
          error: 'NETWORK_ERROR',
        );
      }

      if (e.response?.data != null) {
        throw ApiError.fromJson(e.response!.data);
      }

      throw ApiError(
        statusCode: e.response?.statusCode ?? 500,
        message: S.current.ServerError,
        error: 'DIO_UNKNOWN',
      );
    } catch (_) {
      throw ApiError(
        statusCode: 500,
        message: S.current.ServerError,
        error: 'UNKNOWN',
      );
    }
  }
}
