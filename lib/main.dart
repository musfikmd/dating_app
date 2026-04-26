import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app.dart';
import 'core/binding/binding.dart';
import 'core/helper/select_language_sharedprefer_for_language.dart';
import 'core/helper/shared_prefarenses_helper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);

  await SharedPreferencesHelper().init();

  runApp(MyApp());
}
