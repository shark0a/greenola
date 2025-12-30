import 'package:greenola/Features/profileComplete/data/models/profile_complete_response_model.dart';

abstract class ProfileCompleteRepo {
  Future<ProfileCompleteResponseModel> createProfile(dynamic body);
  // Future<ProfileCompleteResponseModel> createTallWeightProfile(WeightTallRequestBody body);
  // // Future<ProfileCompleteResponseModel> createProfile();
  // // Future<ProfileCompleteResponseModel> createProfile();
}
