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

/// Account creation screen with live password strength guidance.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _confirmFocus = FocusNode();

  bool _accepted = false;
  bool _showAcceptError = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final bool formValid = _formKey.currentState?.validate() ?? false;
    setState(() => _showAcceptError = !_accepted);
    if (!formValid || !_accepted) return;

    final AuthController auth = context.read<AuthController>();
    final bool success = await auth.register(
      name: _nameController.text.trim(),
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
    final NavigatorState navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      navigator.pushReplacementNamed(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AuthController auth = context.watch<AuthController>();
    final AppPalette p = context.palette;
    final int strength = Validators.passwordStrength(_passwordController.text);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: Theme.of(context).brightness == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: AuthShell(
        onBack: _goBack,
        panelTitle: 'Start understanding your work life.',
        panelPoints: const <String>[
          'Create a private account that never leaves this device.',
          'Save glossary terms, employee rights and agreement clauses for later.',
          'Build your knowledge with scenarios, quizzes and progress tracking.',
        ],
        title: 'Create your account',
        subtitle: 'A few details and you are ready to explore WORKTERMS.',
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
                controller: _nameController,
                label: 'Full name',
                hint: 'e.g. Meera Sharma',
                icon: Icons.person_outline_rounded,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                autofillHints: const <String>[AutofillHints.name],
                validator: Validators.name,
                enabled: !auth.busy,
                onChanged: (_) => auth.clearError(),
                onFieldSubmitted: (_) => _emailFocus.requestFocus(),
              ),
              const SizedBox(height: 16),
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
              const SizedBox(height: 16),
              AuthPasswordField(
                controller: _passwordController,
                focusNode: _passwordFocus,
                label: 'Password',
                hint: 'At least 8 characters',
                textInputAction: TextInputAction.next,
                autofillHints: const <String>[AutofillHints.newPassword],
                validator: Validators.password,
                enabled: !auth.busy,
                onChanged: (_) {
                  setState(() {});
                  auth.clearError();
                },
                onFieldSubmitted: (_) => _confirmFocus.requestFocus(),
              ),
              const SizedBox(height: 10),
              _PasswordStrengthMeter(
                score: strength,
                hasInput: _passwordController.text.isNotEmpty,
              ),
              const SizedBox(height: 16),
              AuthPasswordField(
                controller: _confirmController,
                focusNode: _confirmFocus,
                label: 'Confirm password',
                hint: 'Re-enter your password',
                textInputAction: TextInputAction.done,
                autofillHints: const <String>[AutofillHints.newPassword],
                validator: (String? value) =>
                    Validators.confirmPassword(value, _passwordController.text),
                enabled: !auth.busy,
                onChanged: (_) => auth.clearError(),
                onFieldSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: 18),
              InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: auth.busy
                    ? null
                    : () => setState(() {
                          _accepted = !_accepted;
                          if (_accepted) _showAcceptError = false;
                        }),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: Checkbox(
                          value: _accepted,
                          onChanged: auth.busy
                              ? null
                              : (bool? value) => setState(() {
                                    _accepted = value ?? false;
                                    if (_accepted) _showAcceptError = false;
                                  }),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          side: BorderSide(
                            color: _showAcceptError ? p.danger : p.border,
                            width: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'I understand that WORKTERMS is a learning guide, not a substitute for legal advice.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (_showAcceptError && !_accepted) ...<Widget>[
                const SizedBox(height: 6),
                Text(
                  'Please acknowledge this before creating your account.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: p.danger,
                  ),
                ),
              ],
              const SizedBox(height: 22),
              GoldButton(
                label: 'Create Account',
                onPressed: auth.busy ? null : _submit,
                loading: auth.busy,
                trailingArrow: !auth.busy,
              ),
              const SizedBox(height: 18),
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      'Already have an account?',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    TextButton(
                      onPressed: auth.busy ? null : _goBack,
                      child: const Text('Sign in'),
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

class _PasswordStrengthMeter extends StatelessWidget {
  const _PasswordStrengthMeter({
    required this.score,
    required this.hasInput,
  });

  final int score;
  final bool hasInput;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    final Color color = switch (score) {
      0 => p.border,
      1 => p.danger,
      2 => p.warning,
      3 => const Color(0xFF3F8F6B),
      _ => p.success,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: List<Widget>.generate(4, (int index) {
            final bool active = hasInput && index < score.clamp(1, 4);
            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                height: 5,
                margin: EdgeInsets.only(right: index == 3 ? 0 : 6),
                decoration: BoxDecoration(
                  color: active ? color : p.border,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 6),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                hasInput
                    ? Validators.strengthLabel(score)
                    : 'Use 8+ characters with upper, lower case, a number and a symbol.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
