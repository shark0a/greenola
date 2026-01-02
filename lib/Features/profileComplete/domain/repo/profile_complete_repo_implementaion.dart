import 'package:dio/dio.dart';
import 'package:greenola/Features/profileComplete/data/models/alleregens_models/allergens_response_model.dart';
import 'package:greenola/Features/profileComplete/data/models/profile_complete_response_model.dart';
import 'package:greenola/Features/profileComplete/data/models/user_caloreis_models/user_calories_response_model.dart';
import 'package:greenola/Features/profileComplete/domain/repo/profile_complete_repo.dart';
import 'package:greenola/app/core/Services/apis/api_service.dart';
import 'package:greenola/app/core/Services/service_locator.dart';
import 'package:greenola/app/core/utils/cache/secure_storage.dart';
import 'package:greenola/app/core/utils/error/api_error_model.dart';
import 'package:greenola/app/core/utils/helper/apis_end_point.dart';
import 'package:greenola/app/core/utils/helper/app_constant.dart';
import 'package:greenola/generated/l10n.dart';

class ProfileCompleteRepoImplementaion implements ProfileCompleteRepo {
  final ApiService _apiService;

  ProfileCompleteRepoImplementaion({required ApiService apiService})
    : _apiService = apiService;
  @override
  Future<ProfileCompleteResponseModel> createProfile(dynamic body) async {
    final token =
        await getIt.get<SecureStorageService>().getToken(
          AppConstants.keyCustomToken,
        ) ??
        '';
    try {
      var response = await _apiService.post(
        ApisEndpoint.createProfile.path,
        headers: {'Authorization': 'Bearer $token'},
        body: body.toJson(),
      );
      return ProfileCompleteResponseModel.fromJson(response);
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
  Future<AllergensResponse> getAllergensCategories() async {
    final token =
        await getIt.get<SecureStorageService>().getToken(
          AppConstants.keyCustomToken,
        ) ??
        '';
    try {
      var response = await _apiService.get(
        ApisEndpoint.getAllergens.path,
        headers: {'Authorization': 'Bearer $token'},
      );
      return AllergensResponse.fromJson(response);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw ApiError(
          statusCode: 500,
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
  Future<UserCaloriesAndMacrosResponse> getUserCalroies() async {
    try {
      final token =
          await getIt.get<SecureStorageService>().getToken(
            AppConstants.keyCustomToken,
          ) ??
          '';
      var response = await _apiService.get(
        ApisEndpoint.getUserCalories.path,
        headers: {'Authorization': 'Bearer $token'},
      );
      return UserCaloriesAndMacrosResponse.fromJson(response);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw ApiError(
          statusCode: 500,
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
