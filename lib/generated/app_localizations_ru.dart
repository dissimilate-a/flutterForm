// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Форма';

  @override
  String get login => 'Вход';

  @override
  String get email => 'Электронная почта';

  @override
  String get password => 'Пароль';

  @override
  String get rememberMe => 'Запомнить меня';

  @override
  String get dontHaveAccount => 'Нет аккаунта? Зарегистрироваться';

  @override
  String get signUp => 'Регистрация';

  @override
  String get profile => 'Профиль';

  @override
  String get logout => 'Выход';

  @override
  String get error => 'Ошибка';

  @override
  String get selectLanguage => 'Выберите язык';

  @override
  String welcome(Object name) {
    return 'Добро пожаловать, $name!';
  }

  @override
  String get passwordsDontMatch => 'Пароли не совпадают';

  @override
  String get confirm => 'Подтверждение';

  @override
  String get english => 'Английский';

  @override
  String get russian => 'Русский';

  @override
  String get passwordRequired => 'Введите пароль';

  @override
  String get emailRequired => 'Введите Email';

  @override
  String get confirmPasswordRequired => 'Подтвердите пароль';
}
