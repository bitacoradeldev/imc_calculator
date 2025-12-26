import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/my_text.dart';

class NumberSelector extends StatefulWidget {
  final String title;
  final int value;
  final Function() onDecrement;
  final Function() onIncrement;

  const NumberSelector({
    super.key,
    required this.title,
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  State<NumberSelector> createState() => _NumberSelectorState();
}

class _NumberSelectorState extends State<NumberSelector> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundComponent,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w).copyWith(bottom: 22.h),
        child: Column(
          children: [
            Column(
              children: [
                Text(
                  widget.title,
                  style: MyText.title.copyWith(fontWeight: FontWeight.w300),
                ),
                Text(widget.value.toString(), style: MyText.bigText),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FloatingActionButton(
                      heroTag: null,
                      onPressed: () {
                        widget.onDecrement();
                      },
                      shape: const CircleBorder(),
                      backgroundColor: AppColors.primary,
                      child: Icon(
                        Icons.remove,
                        color: AppColors.secondary,
                        size: 32.r,
                      ),
                    ),
                    SizedBox(width: 25.w),
                    FloatingActionButton(
                      heroTag: null,
                      onPressed: () {
                        widget.onIncrement();
                      },
                      shape: const CircleBorder(),
                      backgroundColor: AppColors.primary,
                      child: Icon(
                        Icons.add,
                        color: AppColors.secondary,
                        size: 32.r, 
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
