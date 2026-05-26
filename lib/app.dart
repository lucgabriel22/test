import 'package:flutter/material.dart';
import 'package:sos_cidade/core/constants/app_constants.dart';
import 'package:sos_cidade/presentation/screens/dashboard_screen.dart';

class SosCidadeApp extends StatelessWidget {
  const SosCidadeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        cardTheme: CardThemeData(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}
