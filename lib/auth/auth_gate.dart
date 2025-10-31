import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../pages/login_page.dart';
import '../pages/profile_page.dart';

class AuthGate extends StatelessWidget {
  final List<Locale> supportedLocales;
  final Function(Locale) onLocaleChanged;

  const AuthGate({
    super.key,
    required this.supportedLocales,
    required this.onLocaleChanged,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final session = snapshot.hasData ? snapshot.data!.session : null;

        if (session != null) {
          return ProfilePage(
            supportedLocales: supportedLocales,
            onLocaleChanged: onLocaleChanged,
          );
        } else {
          return LoginPage(
            supportedLocales: supportedLocales,
            onLocaleChanged: onLocaleChanged,
          );
        }
      },
    );
  }
}
