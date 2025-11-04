import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';

void main() {
  runApp(const PerluTukangApp());
}

class PerluTukangApp extends StatelessWidget {
  const PerluTukangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perlu Tukang',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1565C0),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
