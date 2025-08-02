import 'package:flutter/material.dart';
import 'package:my_bmi_calculator/constants/app_colors.dart';
import 'package:my_bmi_calculator/constants/app_text_style.dart';
import 'package:my_bmi_calculator/core/bmi_operations.dart';
import 'package:my_bmi_calculator/generic_widgets/main_container.dart';
import 'package:my_bmi_calculator/pages/input_page.dart';

import '../generic_widgets/custom_app_bar.dart';

class ResultPage extends StatelessWidget {
  ResultPage({required this.height, required this.weight});

  final int weight;
  final double height;

  BMIOperations bmiOperations = BMIOperations();

  @override
  Widget build(BuildContext context) {
    bmiOperations.calculateBMI(weight, height);
    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppBar(),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your Result',
                    style: AppTextStyle.white56Bold.copyWith(fontSize: 40),
                  ),
                  Expanded(
                    child: MainContainer(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              Text(
                                /*bmiOperations.myState!*/ bmiOperations
                                    .getState(),
                                style: TextStyle(
                                  color: /*bmiOperations.myColor*/
                                      bmiOperations.getColor(),
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                bmiOperations.bmiValue!.toStringAsFixed(1),
                                style: AppTextStyle.white56Bold
                                    .copyWith(fontSize: 110),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                'Normal BMI range:',
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 20),
                              ),
                              Text(
                                '18,5 - 25 kg/m2',
                                style: AppTextStyle.white20LetterSpacing
                                    .copyWith(letterSpacing: 0),
                              )
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 40),
                            child: Text(
                              /*bmiOperations.myAdvice!*/ bmiOperations
                                  .getAdvice(),
                              style: AppTextStyle.white20LetterSpacing
                                  .copyWith(letterSpacing: 0),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          MaterialButton(
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context2) => InputPage(),
                ),
              );
            },
            child: Text(
              'RE-CALCULATE YOUR BMI',
              style: AppTextStyle.white20LetterSpacing,
            ),
            minWidth: double.infinity,
            height: 80,
            color: AppColors.projectPinkColor,
          )
        ],
      ),
    );
  }
}
