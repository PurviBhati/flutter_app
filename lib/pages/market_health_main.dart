import 'package:flutter/material.dart';
import 'package:flutter_app/pages/market_health_page.dart';

void main() {
  runApp(const LandingApp());
}

class LandingApp extends StatelessWidget {
  const LandingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF071522),
        useMaterial3: true,
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).apply(
          bodyColor: const Color(0xFFEAF7FF),
          displayColor: const Color(0xFFEAF7FF),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const MarketHealthPage(),
    );
  }
}
