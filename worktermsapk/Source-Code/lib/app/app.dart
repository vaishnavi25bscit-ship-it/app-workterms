import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:workterms/app/routing/app_routes.dart';
import 'package:workterms/core/theme/app_theme.dart';
import 'package:workterms/data/repositories/auth_repository.dart';
import 'package:workterms/data/repositories/learning_repository.dart';
import 'package:workterms/data/services/auth_service.dart';
import 'package:workterms/data/services/storage_service.dart';
import 'package:workterms/state/auth_controller.dart';
import 'package:workterms/state/learning_controller.dart';

/// Root widget that wires storage, auth, learning state and theming together.
class WorkTermsApp extends StatefulWidget {
  const WorkTermsApp({
    super.key,
    required this.storage,
    required this.authService,
  });

  final StorageService storage;
  final AuthService authService;

  @override
  State<WorkTermsApp> createState() => _WorkTermsAppState();
}

class _WorkTermsAppState extends State<WorkTermsApp> {
  late final AuthController _authController;
  late final LearningController _learningController;

  @override
  void initState() {
    super.initState();
    _authController = AuthController(
      LocalAuthRepository(widget.authService),
    );
    _learningController = LearningController(
      LocalLearningRepository(widget.storage),
    );
  }

  @override
  void dispose() {
    _authController.dispose();
    _learningController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthController>.value(value: _authController),
        ChangeNotifierProvider<LearningController>.value(
          value: _learningController,
        ),
      ],
      child: Consumer<LearningController>(
        builder: (BuildContext context, LearningController learning, _) {
          return MaterialApp(
            title: 'WORKTERMS',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: learning.themeMode,
            initialRoute: AppRoutes.splash,
            onGenerateRoute: AppRouter.onGenerateRoute,
          );
        },
      ),
    );
  }
}
