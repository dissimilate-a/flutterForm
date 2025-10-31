import 'package:flutter/material.dart';
import '../generated/app_localizations.dart';
import '../auth/auth_service.dart';

class RegisterPage extends StatefulWidget {
  final List<Locale> supportedLocales;
  final Function(Locale) onLocaleChanged;

  const RegisterPage({
    super.key,
    required this.supportedLocales,
    required this.onLocaleChanged,
  });

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final authService = AuthService();
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  void signUp() async {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text;
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (password != confirmPassword) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.passwordsDontMatch)),
        );
      }
      return;
    }

    try {
      await authService.signUpWithEmailPassword(email, password);
      if (mounted) {
        Navigator.pop(context); 
      }
    } catch (e) {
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
      appBar: AppBar(title: Text(localizations.signUp)),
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
                  ? localizations.emailRequired 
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
                  ? localizations.passwordRequired 
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _confirmPasswordController,
              obscureText: !_isConfirmPasswordVisible,
              decoration: InputDecoration(
                labelText: '${localizations.password} (${localizations.confirm})',
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isConfirmPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  onPressed: () {
                    setState(() {
                      _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                    });
                  },
                ),
              ),
              validator: (value) => value!.isEmpty
                  ? localizations.confirmPasswordRequired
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

            ElevatedButton(
              onPressed: signUp,
              child: Text(localizations.signUp),
            ),
          ],
        ),
      ),
    );
  }
}
