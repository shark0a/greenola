import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/profileComplete/data/models/activity_models/activity_request_body.dart';
import 'package:greenola/Features/profileComplete/data/models/alleregens_models/allergens_request_body_model.dart';
import 'package:greenola/Features/profileComplete/data/models/alleregens_models/allergens_response_model.dart';

import 'package:greenola/Features/profileComplete/data/models/personalize_request_body_model.dart';
import 'package:greenola/Features/profileComplete/data/models/profile_complete_response_model.dart';
import 'package:greenola/Features/profileComplete/data/models/user_caloreis_models/user_calories_response_model.dart';
import 'package:greenola/Features/profileComplete/data/models/weight_tall_request_body.dart';
import 'package:greenola/Features/profileComplete/domain/repo/profile_complete_repo.dart';
import 'package:greenola/app/core/Routes/app_routes.dart';
import 'package:greenola/app/core/Services/service_locator.dart';
import 'package:greenola/app/core/utils/cache/secure_storage.dart';
import 'package:greenola/app/core/utils/error/api_error_model.dart';
import 'package:greenola/app/core/utils/helper/app_constant.dart';
import 'package:greenola/app/core/utils/helper/show_snack_bar.dart';

import '../../data/models/alleregens_models/allergens_enum_model.dart';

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
  String _createPersonalizeProfileErrorMessage = '';
  bool _createPersonalizeProfileIsLoading = false;

  ///============= getterers =================//

  int get genderTypeIndex => _genderTypeIndex;
  bool get createPersonalizeProfileIsLoading =>
      _createPersonalizeProfileIsLoading;
  String get createPersonalizeProfileErrorMessage =>
      _createPersonalizeProfileErrorMessage;

  ///============= togglegePersonlize methode =================//

  void togglegenderType(int index) {
    _genderTypeIndex = index;
    notifyListeners();
  }

  ///============= createPersonalizeProfile =================//

  Future<void> createPersonalizeProfile(BuildContext context) async {
    _createPersonalizeProfileErrorMessage = '';
    _createPersonalizeProfileIsLoading = true;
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
      _createPersonalizeProfileErrorMessage = e.message;
      if (!context.mounted) return;
      showErrorSnackBar(context, _createPersonalizeProfileErrorMessage);
    } finally {
      _createPersonalizeProfileIsLoading = false;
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
  Timer? _debounceTimer;

  void debouncedOnValueChanged(num value, void Function(num) onValueChanged) {
    if (_debounceTimer?.isActive ?? false) {
      _debounceTimer!.cancel();
    }

    _debounceTimer = Timer(const Duration(milliseconds: 50), () {
      onValueChanged(value);
    });
  }

  num _safeGetControllerValue(RulerPickerController controller) {
    try {
      return controller.value;
    } catch (e) {
      log('Error reading controller value: $e');
      return 0;
    }
  }

  void changeControllerValue({
    required RulerPickerController controller,
    required num value,
  }) {
    Timer(const Duration(milliseconds: 10), () {
      try {
        controller.value = value;
      } catch (e) {
        log('Error setting controller value: $e');
      }
    });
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
      final height = _safeGetControllerValue(
        heightController,
      ).toInt().toString();
      final weight = _safeGetControllerValue(
        weightController,
      ).toInt().toString();
      final targetWeight = _safeGetControllerValue(
        targetWeightController,
      ).toInt().toString();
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
  List gymType = const ['not_much', '1-3/week', '3-5/week', '6+/week'];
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
          getAllergensCategories(context);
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

  ///============= createAllergensScreen =================//
  AllergensChoice _allergensselected = AllergensChoice.no;
  bool _showAlergens = false;
  bool _hideAllergesMeals = false;
  Map<int, Allergen> listOfUSerAllergens = {};
  bool get hideAllergesMeals => _hideAllergesMeals;
  bool get showAlergens => _showAlergens;
  AllergensChoice get allergensselected => _allergensselected;

  ///============= HandleAllergensRadioButton =================//
  ///radiobuttongroup
  void change(AllergensChoice value) {
    if (_allergensselected == value) return;
    _allergensselected = value;
    if (_allergensselected.index == 0) {
      log("in zeror");
      _showAlergens = false;
    } else {
      _showAlergens = true;
    }
    notifyListeners();
  }

  ///         toggleHideAllergesMeals

  void toggleHideAllergesMeals() {
    _hideAllergesMeals = !_hideAllergesMeals;
    log(_hideAllergesMeals.toString());
    notifyListeners();
  }

  // handle add to allgreens/////////
  void toggleAddToUserAllegrens(Allergen item) {
    if (listOfUSerAllergens.containsKey(item.id)) {
      listOfUSerAllergens.remove(item.id);
      log(listOfUSerAllergens.keys.toList().toString());
    } else {
      listOfUSerAllergens[item.id] = item;
    }
    notifyListeners();
  }

  bool isTypeinUserAllegrens(Allergen item) {
    if (listOfUSerAllergens.containsKey(item.id)) {
      return true;
    } else {
      return false;
    }
  }

  //handle Allergens Buttom ///
  bool activeButton() {
    if (_allergensselected.index == 1) {
      if (listOfUSerAllergens.isNotEmpty) {
        return true;
      }
      return false;
    } else {
      return true;
    }
  }

  ///============= GetAllergensCategories =================//
  String _getAllergensErrorMessage = '';
  bool _isAllergensFetched = false;
  String get getAllergensErrorMessage => _getAllergensErrorMessage;
  bool get isAllergensFetched => _isAllergensFetched;
  final List<Allergen> _allergensList = [];
  List<Allergen> get allergensList => _allergensList;

  ///============= GetAllergensCategories =================//

  Future<void> getAllergensCategories(BuildContext context) async {
    if (_isAllergensFetched || _allergensList.isNotEmpty) return;

    try {
      log("getAllergensCategories  fetched");
      _getAllergensErrorMessage = '';
      _isAllergensFetched = true;
      var result = await _profileCompleteRepo.getAllergensCategories();
      _allergensList.clear();
      _allergensList.addAll(result.data);
    } on ApiError catch (e) {
      _getAllergensErrorMessage = e.message;
      if (context.mounted) {
        showErrorSnackBar(context, _getAllergensErrorMessage);
      }
    } finally {
      notifyListeners();
    }
  }

  ///============= PostAllergensCategories =================//
  bool _allegrensIsLoading = false;
  bool get allegrensIsLoading => _allegrensIsLoading;
  CustomerData? _customerdata;
  Future<void> createAllergensCategories(BuildContext context) async {
    try {
      _getAllergensErrorMessage = '';
      _allegrensIsLoading = true;
      notifyListeners();
      final phone =
          await getIt.get<SecureStorageService>().getToken(
            AppConstants.phoneNumber,
          ) ??
          '';
      var result = await _profileCompleteRepo.createProfile(
        AllergensRequestBodyModel(
          phone: phone,
          hide_allergen_meals: _hideAllergesMeals,
          allergen_ids: listOfUSerAllergens.keys.toList(),
        ),
      );
      _customerdata = result.data;
      if (context.mounted) {
        await getUserCaloriesAndMarcos(context);
      }
    } on ApiError catch (e) {
      _getAllergensErrorMessage = e.message;
      if (context.mounted) {
        showErrorSnackBar(context, _getAllergensErrorMessage);
      }
    } finally {
      _allegrensIsLoading = false;

      notifyListeners();
    }
  }

  ///============= PostAllergensCategories =================//
  String _getUserCaloriesErrorMessage = '';
  String get getUserCaloriesErrorMessage => _getUserCaloriesErrorMessage;
  bool _getUserCaloriesIsLoading = false;
  bool get getUserCaloriesIsLoading => _getUserCaloriesIsLoading;

  CaloriesAndMacrosData? userCaloriesAndMacrosResponse;

  Future<void> getUserCaloriesAndMarcos(BuildContext context) async {
    try {
      _getUserCaloriesIsLoading = true;
      _getUserCaloriesErrorMessage = '';
      notifyListeners();
      var result = await _profileCompleteRepo.getUserCalroies();
      if (context.mounted) {
        context.go(AppRoutes.kCaloreisAndMacrosScreen);
      }
      userCaloriesAndMacrosResponse = result.data;
    } on ApiError catch (e) {
      _getUserCaloriesErrorMessage = e.message;
      if (context.mounted) {
        showErrorSnackBar(context, _getAllergensErrorMessage);
      }
    } finally {
      _getUserCaloriesIsLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}
