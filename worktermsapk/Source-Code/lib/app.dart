import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/routing/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'services/auth_service.dart';
import 'services/storage_service.dart';
import 'state/auth_controller.dart';
import 'state/learning_controller.dart';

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
    _authController = AuthController(widget.authService);
    _learningController = LearningController(widget.storage);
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
