import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: const Text("IMC Calculator"),
        ),
        backgroundColor: AppColors.background,
        body: ,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
