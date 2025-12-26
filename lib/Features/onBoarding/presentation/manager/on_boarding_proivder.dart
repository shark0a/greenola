import 'package:flutter/material.dart';
import 'package:greenola/Features/onBoarding/data/models/on_boarding_model/on_boarding_body_model.dart';

class OnBoardingProvider extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  List<OnBoardingBodyModel> backgrounds = const [
    OnBoardingBodyModel(backgroundUrl: 'assets/on_boarding/onboarding1.gif'),
    OnBoardingBodyModel(backgroundUrl: 'assets/on_boarding/onboarding2.gif'),
    OnBoardingBodyModel(backgroundUrl: 'assets/on_boarding/onboarding3.gif'),
    OnBoardingBodyModel(backgroundUrl: 'assets/on_boarding/onboarding4.gif'),
    OnBoardingBodyModel(backgroundUrl: 'assets/on_boarding/onboarding4.gif'),
  ];

  void nextPage() {
    if (_currentIndex < backgrounds.length - 1) {
      _currentIndex++;
      notifyListeners();
    }
  }
  String get currentBackground => backgrounds[_currentIndex].backgroundUrl;
}
