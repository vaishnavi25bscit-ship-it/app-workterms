import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workterms/app/app.dart';
import 'package:workterms/data/services/auth_service.dart';
import 'package:workterms/data/services/storage_service.dart';

Future<WorkTermsApp> _buildApp() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  return WorkTermsApp(
    storage: StorageService(prefs),
    authService: AuthService(prefs),
  );
}

Future<void> _reachOnboarding(WidgetTester tester) async {
  await tester.pumpWidget(await _buildApp());
  // Splash stays visible briefly, then transitions to onboarding.
  expect(find.text('Understand Your Work, Know Your Rights'), findsOneWidget);
  await tester.pump(const Duration(milliseconds: 3400));
  await tester.pump(const Duration(milliseconds: 450));
  expect(find.text('Skip'), findsOneWidget);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('splash shows brand tagline and moves to onboarding',
      (WidgetTester tester) async {
    await _reachOnboarding(tester);
    expect(find.text('Work agreements,\nmade simple.'), findsOneWidget);
  });

  testWidgets('onboarding skip opens login and validates empty form',
      (WidgetTester tester) async {
    await _reachOnboarding(tester);
    await tester.tap(find.text('Skip'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));

    expect(find.text('Sign in to WORKTERMS'), findsOneWidget);

    await tester.ensureVisible(find.text('Sign In').first);
    await tester.tap(find.text('Sign In').first);
    await tester.pump();

    expect(find.text('Please enter your email address.'), findsOneWidget);
    expect(find.text('Please enter your password.'), findsOneWidget);
  });

  testWidgets('signed-in learners skip login from onboarding into the shell',
      (WidgetTester tester) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await AuthService(prefs).register(
      name: 'Meera Sharma',
      email: 'meera@example.com',
      password: 'StrongPass1',
    );

    await _reachOnboarding(tester);
    await tester.tap(find.text('Skip'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));

    expect(find.textContaining('Meera'), findsWidgets);
    expect(find.text('Home'), findsWidgets);
    expect(find.text('Glossary'), findsWidgets);
    expect(find.text('Saved'), findsWidgets);
    expect(find.text('Progress'), findsWidgets);
  });
}
