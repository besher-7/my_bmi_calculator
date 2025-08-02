import 'package:flutter/material.dart';
import 'package:my_bmi_calculator/generic_widgets/main_container.dart';

import '../constants/app_text_style.dart';

class IncDecWidget extends StatelessWidget {
  IncDecWidget({
    required this.title,
    required this.number,
    required this.decrementFunction,
    required this.incrementFunction,
  });

  String title;
  String number;
  Function decrementFunction;
  Function incrementFunction;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: MainContainer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              title.toUpperCase(),
              style: AppTextStyle.grey20Shade400,
            ),
            Text(
              number,
              style: AppTextStyle.white56Bold,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    decrementFunction();
                  },
                  child: CircleAvatar(
                    backgroundColor: Color(0xFF6F7DC2),
                    radius: 22,
                    child: Icon(
                      Icons.remove,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(
                  width: 15,
                ),
                GestureDetector(
                  onTap: () {
                    incrementFunction();
                  },
                  child: CircleAvatar(
                    backgroundColor: Color(0xFF6F7DC2),
                    radius: 22,
                    child: Icon(
                      Icons.add,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
