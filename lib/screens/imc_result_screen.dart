import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/my_text.dart';

class ImcResultScreen extends StatelessWidget {
  final double height;
  final int weight;
  const ImcResultScreen({
    super.key,
    required this.height,
    required this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('IMC Calculator', style: MyText.title.copyWith(fontSize: 20, fontWeight: FontWeight.w600)), centerTitle: true, backgroundColor: AppColors.background),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Altura: $height m',
                  style: MyText.title.copyWith(fontSize: 32),
                ),
                const SizedBox(height: 16),
                Text(
                  'Peso: $weight kg',
                  style: MyText.title.copyWith(fontSize: 32),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
