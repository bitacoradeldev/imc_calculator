import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppColors.background,
        body: const Center(
          child: Text('Hello, World!'),
        ),
      ),
    );
  }
}