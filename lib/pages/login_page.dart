import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../generated/app_localizations.dart';
import '../auth/auth_service.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  final List<Locale> supportedLocales;
  final Function(Locale) onLocaleChanged;

  const LoginPage({
    super.key,
    required this.supportedLocales,
    required this.onLocaleChanged,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final authService = AuthService();
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _rememberMe = false;
  bool _isPasswordVisible = false; // Флаг видимости пароля

  @override
  void initState() {
    super.initState();
    _loadRememberMe();
    _debugPrintSavedState();
  }

  Future<void> _loadRememberMe() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _rememberMe = prefs.getBool('remember_me') ?? false;
    });
    _debugPrintSavedState();
  }

  Future<void> _saveRememberMe(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('remember_me', value);
    _debugPrintSavedState();
  }

  Future<void> _debugPrintSavedState() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getBool('remember_me');
    print('Сохранённое значение remember_me: $saved');
  }

  void login() async {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text;
    final password = _passwordController.text;

    try {
      await authService.signInWithEmailPassword(email, password);

      // Проверяем mounted перед навигацией
      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      // Проверяем mounted перед использованием context
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${AppLocalizations.of(context)!.error}: $e'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(localizations.login)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          children: [
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: localizations.email,
                border: OutlineInputBorder(),
              ),
              validator: (value) => value!.isEmpty
                  ? localizations.emailRequired // ← переводимое сообщение
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _passwordController,
              obscureText: !_isPasswordVisible,
              decoration: InputDecoration(
                labelText: localizations.password,
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),
              ),
              validator: (value) => value!.isEmpty
                  ? localizations.passwordRequired // ← переводимое сообщение
                  : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<Locale>(
              initialValue: Localizations.localeOf(context),
              items: widget.supportedLocales.map((locale) {
                return DropdownMenuItem<Locale>(
                  value: locale,
                  onTap: () {
                    widget.onLocaleChanged(locale);
                  },
                  child: Text(
                    locale.languageCode == 'en'
                        ? localizations.english
                        : localizations.russian,
                  ),
                );
              }).toList(),
              onChanged: (_) {},
              decoration: InputDecoration(
                labelText: localizations.selectLanguage,
                border: OutlineInputBorder(),
                prefixIcon: const Icon(Icons.language),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Switch(
                  value: _rememberMe,
                  onChanged: (bool value) async {
                    setState(() {
                      _rememberMe = value;
                    });
                    await _saveRememberMe(value);
                  },
                  activeTrackColor: Colors.lightGreenAccent,
                  activeColor: Colors.green,
                ),
                Text(localizations.rememberMe),
              ],
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: login,
              child: Text(localizations.login),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => RegisterPage(
                  supportedLocales: widget.supportedLocales,
                  onLocaleChanged: widget.onLocaleChanged,
                )),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Center(
                  child: Text(
                    localizations.dontHaveAccount,
                    style: TextStyle(color: Theme.of(context).colorScheme.primary),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}