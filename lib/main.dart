
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:greenola/app/core/Services/service_locator.dart';
import 'package:greenola/greenola_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _initAppMethode();
  runApp( GreenolaApp(), );
}


Future<void> _initAppMethode() async {
  await dotenv.load(fileName: ".env");
  await setupServiceLocator();
}
