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
      appBar: toolbarResult(),
      body: bodyResult(),
    );
  }

  AppBar toolbarResult() => AppBar(
    title: Text(
      'IMC Calculator',
      style: MyText.title.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
    ),
    centerTitle: true,
    backgroundColor: AppColors.background,
  );

  // Body Result:
  Padding bodyResult() {
    double imcResult = weight / ((height / 100) * (height / 100));
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Result',
            style: MyText.title.copyWith(
              fontSize: 40,
              fontWeight: FontWeight.w700,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 25,
                right: 0,
                bottom: 49,
                left: 0,
              ),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 58, right: 34, bottom: 212, left: 34),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        'Normal',
                        style: MyText.title.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text('${imcResult.toStringAsFixed(1)}', style: MyText.bigText.copyWith(
                        fontSize: 64,
                        fontWeight: FontWeight.w700,
                      ),),
                      Text(
                        'You have a normal body weight. Good job!',
                        style: MyText.title.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  
                ),
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 100,
            child: ElevatedButton(
              onPressed: () {},
              style: ButtonStyle(
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(60),
                  ),
                ),
                backgroundColor: WidgetStateProperty.all(AppColors.primary),
              ),
              child: Text(
                'Re-Calculate',
                style: MyText.title.copyWith(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
