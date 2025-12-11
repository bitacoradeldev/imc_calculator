import 'package:flutter/material.dart';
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
        //hombre
        Column(
          children: [
            Image.asset("assets/images/male.png", height: 100),
            Text("Male", style: MyText.title),
          ],
        ),
        //Mujer
        Column(
          children: [
            Image.asset("assets/images/female.png", height: 100),
            Text(
              "Female",
              style: MyText.title,
            ),
          ],
        ),
      ],
    );
  }
}
