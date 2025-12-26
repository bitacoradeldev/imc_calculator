import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/screens/imc_home_screen.dart';
import 'package:imc_calculator/core/my_text.dart';

void main() {
  runApp(
    ScreenUtilInit(
      designSize: const Size(440, 986), // Dimensions iPhone 17 Pro Max
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          // Main Settings
          title: "IMC Calculator",

          // Style & Theme
          theme: ThemeData(fontFamily: 'Inter'),
          debugShowCheckedModeBanner: false,

          // Content
          home: Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.background,
              title: Text(
                "IMC Calculator".toUpperCase(),
                style: MyText.title.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: const ImcHomeScreen(), // ← main screen
            ),
          ),
        );
      },
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ImcHomeScreen();
  }
}
