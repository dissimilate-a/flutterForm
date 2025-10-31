         import 'package:auth/auth/auth_gate.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_localizations/flutter_localizations.dart'; 
import 'package:auth/generated/app_localizations.dart'; 

void main() async {
  await Supabase.initialize(
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVxeWt1ZG1pY2Nhdmx1eHpxcGZjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE3MzM5ODgsImV4cCI6MjA3NzMwOTk4OH0.EmlaRUIlJjjbu4O74ljkK1V5EiTekgrbSo3EoFtyPsE",
    url: "https://eqykudmiccavluxzqpfc.supabase.co",
  );

  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  Locale? _locale;


  final List<Locale> _supportedLocales = [
    const Locale('en', 'US'),
    const Locale('ru', 'RU'),
  ];

  void changeLanguage(Locale newLocale) {
    print('Смена языка: $newLocale');
    setState(() => _locale = newLocale);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: _locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: _supportedLocales,
      home: AuthGate(
        supportedLocales: _supportedLocales,
        onLocaleChanged: changeLanguage,
      ),
    );
  }
}
