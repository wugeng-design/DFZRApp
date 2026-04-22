import 'package:flutter/material.dart';
import 'package:dao_app/screens/main_screen.dart';
import 'package:dao_app/utils/app_theme.dart';

void main() {
  runApp(const DaoApp());
}

class DaoApp extends StatelessWidget {
  const DaoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dao · 道',
      theme: AppTheme.lightTheme,
      home: const MainScreen(),
    );
  }
}