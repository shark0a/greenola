import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/app/core/Routes/app_routes.dart';
import 'package:video_player/video_player.dart';

class SplashScreenProvider extends ChangeNotifier {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  VideoPlayerController get controller => _controller;
  bool get isInitialized => _isInitialized;

  SplashScreenProvider(BuildContext context) {
    _initVideo(context);
  }

  Future<void> _initVideo(BuildContext context) async {
    _controller = VideoPlayerController.asset('assets/on_boarding/splash.mp4');

    await _controller.initialize();
    _controller
      ..setLooping(false)
      ..play();

    _controller.addListener(() {
      if (_controller.value.position.inSeconds >=
          _controller.value.duration.inSeconds - 2) {
        if (context.mounted) {
          context.go(AppRoutes.kOnBoardingScreen);
        }
      }
    });

    _isInitialized = true;
    notifyListeners();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
