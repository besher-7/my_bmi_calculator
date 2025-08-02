import 'package:flutter/material.dart';
import 'package:my_bmi_calculator/generic_widgets/main_container.dart';

class TextIconWidget extends StatelessWidget {
  TextIconWidget(this.icon, this.text, this.onPress);

  final IconData icon;
  final String text;
  final Function onPress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onPress();
      },
      child: Column(
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 74,
          ),
          Text(
            text.toUpperCase(),
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
            ),
          )
        ],
      ),
    );
  }
}
