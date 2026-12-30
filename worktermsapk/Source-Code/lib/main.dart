import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:workterms/app/app.dart';
import 'package:workterms/data/services/auth_service.dart';
import 'package:workterms/data/services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  runApp(
    WorkTermsApp(
      storage: StorageService(prefs),
      authService: AuthService(prefs),
    ),
  );
}
