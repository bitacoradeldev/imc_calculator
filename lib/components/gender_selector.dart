import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/my_text.dart';

class GenderSelector extends StatefulWidget {
  const GenderSelector({super.key});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  String? selectedGender;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //hombre:
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedGender = "male";
              });
            },
            child: Padding(
              padding: EdgeInsets.only(
                left: 20.w,
                right: 12.w,
                top: 20.h,
                bottom: 12.5.h,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: selectedGender == "male"
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 16.h,
                    left: 16.w,
                    right: 8.w,
                    bottom: 16.h,
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/images/male.png", height: 100.h),
                      SizedBox(height: 8.h),
                      Text("Male", style: MyText.title),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

        //Female:
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedGender = "female";
              });
            },
            child: Padding(
              padding: EdgeInsets.only(
                left: 12.w,
                right: 20.w,
                top: 20.h,
                bottom: 12.5.h,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: selectedGender == "female"
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 16.h,
                    left: 8.w,
                    right: 16.w,
                    bottom: 16.h,
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/images/female.png", height: 100.h),
                      SizedBox(height: 8.h),
                      Text("Female", style: MyText.title),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
