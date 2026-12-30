import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'package:workterms/app/routing/app_routes.dart';
import 'package:workterms/core/theme/app_colors.dart';
import 'package:workterms/core/utils/validators.dart';
import 'package:workterms/core/widgets/apk_download_button.dart';
import 'package:workterms/core/widgets/app_buttons.dart';
import 'package:workterms/state/auth_controller.dart';
import 'package:workterms/features/auth/presentation/widgets/auth_widgets.dart';

/// Sign-in screen for returning learners.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final AuthController auth = context.read<AuthController>();
    final bool success = await auth.login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
    if (!mounted || !success) return;
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.home,
      (Route<dynamic> route) => false,
    );
  }

  void _goBack() {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AuthController auth = context.watch<AuthController>();
    final AppPalette p = context.palette;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: Theme.of(context).brightness == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: AuthShell(
        onBack: _goBack,
        panelTitle: 'Welcome back.\nKeep learning with confidence.',
        panelPoints: const <String>[
          'Pick up your saved terms, clauses and progress exactly where you left off.',
          'Search 113 employment terms and five plain-language learning categories.',
          'Practise real workplace scenarios and track every topic you complete.',
        ],
        title: 'Sign in to WORKTERMS',
        subtitle: 'Use the email and password you registered on this device.',
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (auth.error != null) ...<Widget>[
                AuthMessageBanner(message: auth.error!),
                const SizedBox(height: 18),
              ],
              AuthTextField(
                controller: _emailController,
                focusNode: _emailFocus,
                label: 'Email address',
                hint: 'you@example.com',
                icon: Icons.alternate_email_rounded,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const <String>[AutofillHints.email],
                validator: Validators.email,
                enabled: !auth.busy,
                onChanged: (_) => auth.clearError(),
                onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
              ),
              const SizedBox(height: 18),
              AuthPasswordField(
                controller: _passwordController,
                focusNode: _passwordFocus,
                label: 'Password',
                hint: 'Enter your password',
                textInputAction: TextInputAction.done,
                autofillHints: const <String>[AutofillHints.password],
                validator: Validators.loginPassword,
                enabled: !auth.busy,
                onChanged: (_) => auth.clearError(),
                onFieldSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Icon(Icons.lock_rounded, size: 14, color: p.textMuted),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Passwords are salted and hashed on this device.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              GoldButton(
                label: 'Sign In',
                onPressed: auth.busy ? null : _submit,
                loading: auth.busy,
                trailingArrow: !auth.busy,
              ),
              const SizedBox(height: 20),
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      'New to WORKTERMS?',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    TextButton(
                      onPressed: auth.busy
                          ? null
                          : () {
                              auth.clearError();
                              Navigator.of(context).pushReplacementNamed(
                                AppRoutes.register,
                              );
                            },
                      child: const Text('Create an account'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: p.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: p.border),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Icon(Icons.info_outline_rounded, size: 17, color: p.gold),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        'WORKTERMS accounts are stored only on this device. '
                        'If you used the app on another device or cleared app data, create a new account.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
              const ApkDownloadButton(topSpacing: 12),
            ],
          ),
        ),
      ),
    );
  }
}
