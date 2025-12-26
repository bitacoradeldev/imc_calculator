import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:imc_calculator/core/app_colors.dart';

class MyText {
  static final TextStyle title = TextStyle(
    color: AppColors.secondary,
    fontSize: 20.sp, // Tamaño de texto responsive
    fontWeight: FontWeight.w400, // regular
  );

  static final TextStyle bigText = TextStyle(
    color: AppColors.secondary,
    fontSize: 40.sp, // Tamaño de texto responsive
    fontWeight: FontWeight.w700, // bold
  );
}
