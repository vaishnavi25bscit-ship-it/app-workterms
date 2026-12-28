/// Reusable form validators for authentication and future forms.
class Validators {
  Validators._();

  static final RegExp _emailPattern = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  static String? name(String? value) {
    final String text = (value ?? '').trim();
    if (text.isEmpty) return 'Please enter your full name.';
    if (text.length < 2) return 'Name must be at least 2 characters.';
    if (text.length > 60) return 'Name must be 60 characters or fewer.';
    if (!RegExp(r'[A-Za-z]').hasMatch(text)) {
      return 'Please enter a valid name.';
    }
    return null;
  }

  static String? email(String? value) {
    final String text = (value ?? '').trim();
    if (text.isEmpty) return 'Please enter your email address.';
    if (!_emailPattern.hasMatch(text)) {
      return 'Enter a valid email, like name@example.com.';
    }
    return null;
  }

  static String? password(String? value) {
    final String text = value ?? '';
    if (text.isEmpty) return 'Please enter your password.';
    if (text.length < 8) return 'Use at least 8 characters.';
    if (text.length > 72) return 'Password must be 72 characters or fewer.';
    if (!RegExp(r'[A-Z]').hasMatch(text)) {
      return 'Include at least one uppercase letter.';
    }
    if (!RegExp(r'[a-z]').hasMatch(text)) {
      return 'Include at least one lowercase letter.';
    }
    if (!RegExp(r'[0-9]').hasMatch(text)) {
      return 'Include at least one number.';
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if ((value ?? '').isEmpty) return 'Please re-enter your password.';
    if (value != password) return 'Passwords do not match.';
    return null;
  }

  static String? loginPassword(String? value) {
    if ((value ?? '').isEmpty) return 'Please enter your password.';
    return null;
  }

  /// 0 to 4 — used to render the password strength meter.
  static int passwordStrength(String value) {
    if (value.isEmpty) return 0;
    int score = 0;
    if (value.length >= 8) score++;
    if (value.length >= 12) score++;
    if (RegExp(r'[A-Z]').hasMatch(value) && RegExp(r'[a-z]').hasMatch(value)) {
      score++;
    }
    if (RegExp(r'[0-9]').hasMatch(value)) score++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(value)) score++;
    return score.clamp(0, 4);
  }

  static String strengthLabel(int score) => switch (score) {
        0 => 'Enter a password',
        1 => 'Weak password',
        2 => 'Fair password',
        3 => 'Good password',
        _ => 'Strong password',
      };
}
