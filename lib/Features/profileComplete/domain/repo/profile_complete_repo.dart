import 'package:greenola/Features/profileComplete/data/models/alleregens_models/allergens_response_model.dart';
import 'package:greenola/Features/profileComplete/data/models/profile_complete_response_model.dart';
import 'package:greenola/Features/profileComplete/data/models/user_caloreis_models/user_calories_response_model.dart';

abstract class ProfileCompleteRepo {
  Future<ProfileCompleteResponseModel> createProfile(dynamic body);
  Future<AllergensResponse> getAllergensCategories();
  Future<UserCaloriesAndMacrosResponse> getUserCalroies();
  // Future<ProfileCompleteResponseModel> createTallWeightProfile(WeightTallRequestBody body);
  // // Future<ProfileCompleteResponseModel> createProfile();
  // // Future<ProfileCompleteResponseModel> createProfile();
}
