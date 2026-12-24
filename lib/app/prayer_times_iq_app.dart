import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'app_shell.dart';

class PrayerTimesIqApp extends StatelessWidget {
  const PrayerTimesIqApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'PrayerTimes-IQ',
    debugShowCheckedModeBanner: false,
    locale: const Locale('ar'),
    supportedLocales: const [Locale('ar'), Locale('en')],
    localizationsDelegates: const [
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF145B48)),
      scaffoldBackgroundColor: const Color(0xFFF4F6F2),
      appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFF4F6F2), foregroundColor: Color(0xFF183329)),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: Color(0xFFE0F1E7),
        labelTextStyle: WidgetStatePropertyAll(TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
      ),
    ),
    home: const AppShell(),
  );
}
