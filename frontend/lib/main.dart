import 'package:flutter/material.dart';
import 'package:kape_kaagapay/screens/home_screen.dart';
import 'package:kape_kaagapay/services/api_service.dart';

void main() {
  runApp(const KapeKaagapayApp());
}

class KapeKaagapayApp extends StatelessWidget {
  const KapeKaagapayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KapeKaagapay',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        primaryColor: const Color(0xFF6F4E37),
        scaffoldBackgroundColor: const Color(0xFFF5F5DC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6F4E37),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6F4E37),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
