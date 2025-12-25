import 'package:flutter/material.dart';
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
              padding: const EdgeInsets.only(left: 20, right: 12, top: 20, bottom: 12.5),
              child: Container(
                decoration: BoxDecoration(
                  color: selectedGender == "male"
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 16,
                    left: 16,
                    right: 8,
                    bottom: 16,
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/images/male.png", height: 100),
                      SizedBox(height: 8),
                      Text("Male", style: MyText.title,),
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
              padding: const EdgeInsets.only(left: 12, right: 20, top: 20, bottom: 12.5),
              child: Container(
                decoration: BoxDecoration(
                  color: selectedGender == "female"
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 16,
                    left: 8,
                    right: 16,
                    bottom: 16,
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/images/female.png", height: 100),
                      SizedBox(height: 8),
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
