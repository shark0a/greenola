import 'package:flutter/material.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/profileComplete/data/models/activity_models/activity_request_body.dart';
import 'package:greenola/Features/profileComplete/data/models/personalize_request_body_model.dart';
import 'package:greenola/Features/profileComplete/data/models/weight_tall_request_body.dart';
import 'package:greenola/Features/profileComplete/domain/repo/profile_complete_repo.dart';
import 'package:greenola/app/core/Routes/app_routes.dart';
import 'package:greenola/app/core/Services/service_locator.dart';
import 'package:greenola/app/core/utils/cache/secure_storage.dart';
import 'package:greenola/app/core/utils/error/api_error_model.dart';
import 'package:greenola/app/core/utils/helper/app_constant.dart';
import 'package:greenola/app/core/utils/helper/show_snack_bar.dart';

class ProfileCompleteProvider extends ChangeNotifier {
  ProfileCompleteProvider({required ProfileCompleteRepo profileCompleteRepo})
    : _profileCompleteRepo = profileCompleteRepo;

  //repo

  final ProfileCompleteRepo _profileCompleteRepo;

  ///============= personalizeSCreen Controllers  =================//

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController birthDayController = TextEditingController();

  int _genderTypeIndex = 0;
  String _createProfileErrorMessage = '';
  bool _createProfileIsLoading = false;

  ///============= getterers =================//

  int get genderTypeIndex => _genderTypeIndex;
  bool get createProfileIsLoading => _createProfileIsLoading;
  String get createProfileErrorMessage => _createProfileErrorMessage;

  ///============= togglegePersonlize methode =================//

  void togglegenderType(int index) {
    _genderTypeIndex = index;
    notifyListeners();
  }

  ///============= createPersonalizeProfile =================//

  Future<void> createPersonalizeProfile(BuildContext context) async {
    _createProfileErrorMessage = '';
    _createProfileIsLoading = true;
    notifyListeners();
    try {
      final phone =
          await getIt.get<SecureStorageService>().getToken(
            AppConstants.phoneNumber,
          ) ??
          '';
      var result = await _profileCompleteRepo.createProfile(
        PersonalizeRequestBodyModel(
          firstName: firstNameController.text.trim(),
          lastName: lastNameController.text.trim(),
          gender: _genderTypeIndex == 0 ? 'male' : 'female',
          dateOfBirth: birthDayController.text.trim(),
          email: emailController.text.trim(),
          forceSkip: false,
          phone: phone,
        ),
      );
      if ((result.data.registerStep ?? 1) > 1) {
        if (context.mounted) {
          context.push(AppRoutes.kTallWeightScreen);
        }
      }
    } on ApiError catch (e) {
      _createProfileErrorMessage = e.message;
      if (!context.mounted) return;
      showErrorSnackBar(context, _createProfileErrorMessage);
    } finally {
      _createProfileIsLoading = false;
      notifyListeners();
    }
  }

  ///============= Tall&WeightScreen =================//

  String _createTallWeightErrorMessage = '';
  String get createTallWeightErrorMessage => _createTallWeightErrorMessage;
  bool _createTallWeightIsLoading = false;
  bool get createTallWeightIsLoading => _createTallWeightIsLoading;

  ///============Tall&WeightScreen Controller  =============///
  RulerPickerController heightController = RulerPickerController(value: 180);
  RulerPickerController weightController = RulerPickerController(value: 60);
  RulerPickerController targetWeightController = RulerPickerController(
    value: 70,
  );

  ///============Controller add valuueu Controller  =============///

  void changeControllerValue({
    required RulerPickerController controller,
    required num value,
  }) {
    controller.value = value;
    notifyListeners();
  }

  ///============= createTallWeightProfile =================//

  Future<void> createTallWeightProfile(BuildContext context) async {
    _createTallWeightErrorMessage = '';
    _createTallWeightIsLoading = true;
    notifyListeners();
    try {
      final phone =
          await getIt.get<SecureStorageService>().getToken(
            AppConstants.phoneNumber,
          ) ??
          '';
      final height = heightController.value.toInt().toString();
      final weight = weightController.value.toInt().toString();
      final targetWeight = targetWeightController.value.toInt().toString();
      var result = await _profileCompleteRepo.createProfile(
        TallWeightRequestBody(
          phone: phone,
          height: height,
          weight: weight,
          targetWeight: targetWeight,
        ),
      );
      if ((result.data.registerStep ?? 1) > 2) {
        if (context.mounted) {
          context.push(AppRoutes.kActivityScreen);
        }
      }
    } on ApiError catch (e) {
      _createTallWeightErrorMessage = e.message;
      if (!context.mounted) return;
      showErrorSnackBar(context, _createTallWeightErrorMessage);
    } finally {
      _createTallWeightIsLoading = false;
      notifyListeners();
    }
  }

  ///============= ActivityScreen =================//
  List goalsType = const ['lose_weight', 'gain_muscle', 'stay_fit'];
  List gymType = const ['not_much', ' 1-3/week', '3-5/week', '6+/week'];
  int _activityHowOfenGoGymIndex = 0;
  int _activityGoalsIndex = 0;
  String _createActivitytErrorMessage = '';
  bool _createActivitytIsLoading = false;

  ///============= Geeeeeter =================//

  String get createActivitytErrorMessage => _createActivitytErrorMessage;
  bool get createActivitytIsLoading => _createActivitytIsLoading;
  int get activityHowOfenGoGymIndex => _activityHowOfenGoGymIndex;
  int get activityGoalsIndex => _activityGoalsIndex;

  ///============= togglessssActivityMehtods =================//

  void toggleActivityGoalsIndex(int index) {
    _activityGoalsIndex = index;
    notifyListeners();
  }

  void toggleHowOfenGoGymIndex(int index) {
    _activityHowOfenGoGymIndex = index;
    notifyListeners();
  }

  ///============= createActivityProfile =================//

  Future<void> createActivityProfile(BuildContext context) async {
    _createActivitytErrorMessage = '';
    _createActivitytIsLoading = true;
    notifyListeners();
    try {
      final phone =
          await getIt.get<SecureStorageService>().getToken(
            AppConstants.phoneNumber,
          ) ??
          '';

      var result = await _profileCompleteRepo.createProfile(
        ActivityRequestBody(
          activity: gymType[_activityHowOfenGoGymIndex],
          goal: goalsType[_activityGoalsIndex],
          phone: phone,
        ),
      );
      if ((result.data.registerStep ?? 1) > 3) {
        if (context.mounted) {
          context.push(AppRoutes.kAllergensScreen);
        }
      }
    } on ApiError catch (e) {
      _createActivitytErrorMessage = e.message;
      if (!context.mounted) return;
      showErrorSnackBar(context, _createActivitytErrorMessage);
    } finally {
      _createActivitytIsLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    birthDayController.dispose();
    super.dispose();
  }
}
