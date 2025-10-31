// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get title => 'My form';

  @override
  String get login => 'Login';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get dontHaveAccount => 'Don\'t have an account? Sign Up';

  @override
  String get signUp => 'Sign Up';

  @override
  String get profile => 'Profile';

  @override
  String get logout => 'Logout';

  @override
  String get error => 'Error';

  @override
  String get selectLanguage => 'Select language';

  @override
  String welcome(Object name) {
    return 'Welcome, $name!';
  }

  @override
  String get passwordsDontMatch => 'Passwords don\'t match';

  @override
  String get confirm => 'Confirm';

  @override
  String get english => 'English';

  @override
  String get russian => 'Russian';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get emailRequired => 'Email is required';

  @override
  String get confirmPasswordRequired => 'Confirm password is required';
}
