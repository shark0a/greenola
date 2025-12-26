import 'package:flutter/material.dart';
import 'package:greenola/app/core/Services/service_locator.dart';
import 'package:greenola/greenola_app.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  runApp(const GreenolaApp());
}
