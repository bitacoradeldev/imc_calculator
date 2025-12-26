import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/my_text.dart';

class HeightSelector extends StatefulWidget {
  final double selectedHeight;
  final Function(double) onHeightChange;

  const HeightSelector({
    super.key,
    required this.selectedHeight,
    required this.onHeightChange,
  });

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        top: 12.5.h,
        bottom: 12.5.h,
      ),
      child: Container(
        padding: EdgeInsets.only(
          top: 25.h,
          bottom: 30.h,
          left: 16.w,
          right: 16.w,
        ),
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          children: [
            Text(
              "Height",
              style: MyText.title.copyWith(fontWeight: FontWeight.w300),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.selectedHeight.toStringAsFixed(0),
                  style: MyText.bigText,
                ),
                SizedBox(width: 1.w),
                Padding(
                  padding: EdgeInsets.only(top: 20.h),
                  child: Text(
                    "cm",
                    style: MyText.title.copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            Slider(
              value: widget.selectedHeight,
              onChanged: (newHeight) {
                setState(() {
                  widget.onHeightChange(newHeight);
                });
              },
              min: 150,
              max: 220,
              divisions: 70,
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
