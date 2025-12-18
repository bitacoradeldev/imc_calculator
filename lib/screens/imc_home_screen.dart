import 'package:flutter/material.dart';
import 'package:imc_calculator/components/gender_selector.dart';
import 'package:imc_calculator/components/height_selector.dart';
import 'package:imc_calculator/components/number_selector.dart';

class ImcHomeScreen extends StatefulWidget {
  const ImcHomeScreen({super.key});

  @override
  State<ImcHomeScreen> createState() => _ImcHomeScreenState();
}

class _ImcHomeScreenState extends State<ImcHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        GenderSelector(),
        HeightSelector(),
        Padding(
          padding: EdgeInsets.only(left: 20, right: 20, top: 12.5, bottom: 10),
          child: Row(
            children: [
              Expanded(child: NumberSelector(title: "Weight", initialValue: 60)),
              SizedBox(width: 24),
              Expanded(child: NumberSelector(title: "Age", initialValue: 20)),
            ],
          ),
        ),
      ],
    );
  }
}