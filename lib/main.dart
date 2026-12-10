import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  runApp(const NilamApp());
}

class NilamApp extends StatelessWidget {
  const NilamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Nilam Smart',
      debugShowCheckedModeBanner: false,
      supportedLocales: const [Locale('ta'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF16834A)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F8F5),
      ),
      home: const HomeScreen(),
    );
  }
}
