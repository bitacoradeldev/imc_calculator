import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
      body: bodyResult(context),
    );
  }

  AppBar toolbarResult() => AppBar(
    title: Text(
      'IMC Calculator',
      style: MyText.title.copyWith(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
      ),
    ),
    centerTitle: true,
    backgroundColor: AppColors.background,
  );

  // Body Result:
  Padding bodyResult(BuildContext context) {
    double imcResult = weight / ((height / 100) * (height / 100));
    return Padding(
      padding: EdgeInsets.only(
  top: 25.w,
  right: 25.w,
  bottom: 17.w,
  left: 25.w,
),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Result',
            style: MyText.title.copyWith(
              fontSize: 40.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                top: 25.h,
                right: 0.w,
                bottom: 49.h,
                left: 0.w,
              ),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 58.h,
                    right: 34.w,
                    bottom: 212.h,
                    left: 34.w,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        getTitleByIMC(imcResult),
                        style: MyText.title.copyWith(
                          fontWeight: FontWeight.w600,
                          color: getColorFromIMC(imcResult),
                          fontSize: 22.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        imcResult.toStringAsFixed(1),
                        style: MyText.bigText.copyWith(
                          fontSize: 70.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        getDescriptionByIMC(imcResult),
                        style: MyText.title.copyWith(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.only(
              top: 0.h,
              right: 0.w,
              bottom: 0.h,
              left: 0.w,
            ),
            width: double.infinity,
            height: 105.h,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ButtonStyle(
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(60.r),
                  ),
                ),
                backgroundColor: WidgetStateProperty.all(AppColors.primary),
              ),
              child: Text(
                'Re-Calculate',
                style: MyText.title.copyWith(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color? getColorFromIMC(double imcResult) {
    return switch (imcResult) {
      < 18.5 => Colors.blue, //low weight
      < 24.9 => Colors.green, //normal weight
      < 29.99 => Colors.orange, //overweight
      _ => Colors.red, //obesity
    };
  }

  String getTitleByIMC(double imcResult) {
    return switch (imcResult) {
      < 18.5 => 'Low', //low weight
      < 24.9 => 'Normal', //normal weight
      < 29.99 => 'Overweight', //overweight
      _ => 'Obesity', //obesity
    };
  }

  String getDescriptionByIMC(double imcResult) {
    return switch (imcResult) {
      < 18.5 =>
        'You have a lower than normal body weight. You can eat a bit more.', //low weight
      < 24.9 => 'You have a normal body weight. Good job!', //normal weight
      < 29.99 =>
        'You have a higher than normal body weight. Try to exercise more.', //overweight
      _ =>
        'You have a much higher than normal body weight. Consult your doctor.', //obesity
    };
  }
}
