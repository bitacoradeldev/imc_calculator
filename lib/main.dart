import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/screens/imc_home_screen.dart';
import 'package:imc_calculator/core/my_text.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Main Settings
      title: "IMC Calculator",

      // Style & Theme
      theme: ThemeData(fontFamily: 'Inter'),
      debugShowCheckedModeBanner: false,

      // Content
      home: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.background,
            title: Text(
              "IMC Calculator".toUpperCase(),
              style: MyText.title.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          backgroundColor: AppColors.background,
          body: ImcHomeScreen(),
        ),
      ),
    );
  }
}
