import 'package:flutter/material.dart';
import 'package:my_bmi_calculator/constants/app_colors.dart';

class MainContainer extends StatelessWidget {
  MainContainer({required this.child, this.selectedColor});

  final Widget child;
  Color? selectedColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 25),
      decoration: BoxDecoration(
        color: selectedColor ?? AppColors.containerColor,
        borderRadius: BorderRadius.circular(5),
      ),
      child: child,
    );
  }
}
