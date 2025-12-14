import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/my_text.dart';

class HeightSelector extends StatefulWidget {
  const HeightSelector({super.key});

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  double height = 150; //altura inicial
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Height",
          style: MyText.title.copyWith(fontWeight: FontWeight.w300),
        ),
        Text("$height cm", style: MyText.bigText),
        Slider(
          value: height,
          onChanged: (newHeight) {
            setState(() {
              height = newHeight;
            });
          },
          min: 150,
          max: 220,
          divisions: 70,
          activeColor: AppColors.primary,
        ),
      ],
    );
  }
}
