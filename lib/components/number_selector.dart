import 'package:flutter/material.dart';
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
        borderRadius: BorderRadius.circular(12),

      ),

      child: Padding(
        padding: const EdgeInsets.all(12).copyWith(bottom: 20),
        child: Column(
          children: [
            Column(
              children: [
                //title:
                Text(
                  widget.title,
                  style: MyText.title.copyWith(fontWeight: FontWeight.w300),
                ),
                //number:
                Text(widget.value.toString(), style: MyText.bigText),
                //buttons:
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //add(-):
                    FloatingActionButton(
                      heroTag: null,
                      onPressed: () {
                        widget.onDecrement();
                      },
                      shape: const CircleBorder(),
                      backgroundColor: AppColors.primary,
                      child: const Icon(Icons.remove, color: AppColors.secondary, size:32, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 42),
                    //remove(+):
                    FloatingActionButton(
                      heroTag: null,
                      onPressed: () {
                        widget.onIncrement();
                      },
                      shape: const CircleBorder(),
                      backgroundColor: AppColors.primary,
                      child: const Icon(Icons.add, color: AppColors.secondary, size:32, fontWeight: FontWeight.w600),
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
