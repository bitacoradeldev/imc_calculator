import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/my_text.dart';

class HeightSelector extends StatefulWidget {

  final double selectedHeight;
  final Function(double) onHeightChange;

  const HeightSelector({super.key, required this.selectedHeight, required this.onHeightChange});



  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  double height = 150; //altura inicial
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 12.5, bottom: 12.5),
      child: Container(
        padding: const EdgeInsets.only(
          top: 25,
          bottom: 30,
          left: 16,
          right: 16,
        ),
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(12),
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
                Text(widget.selectedHeight.toStringAsFixed(0), style: MyText.bigText),
                const SizedBox(width: 1),
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Text(
                    "cm",
                    style: MyText.title.copyWith(
                      fontSize: 15,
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
