import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:my_bmi_calculator/constants/app_text_style.dart';
import 'package:my_bmi_calculator/generic_widgets/inc_dec_widget.dart';
import 'package:my_bmi_calculator/generic_widgets/main_container.dart';
import 'package:my_bmi_calculator/pages/result_page.dart';

import '../constants/app_colors.dart';
import '../generic_widgets/custom_app_bar.dart';
import '../generic_widgets/text_icon_widget.dart';

class InputPage extends StatefulWidget {
  InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  double height = 183;
  int weight = 74;
  int age = 19;
  Gender? selectedGender;

  //null

  // Color l = Colors.red;

  @override
  Widget build(BuildContext context) {
    // l = (1==1) ? Colors.transparent : AppColors.containerColor;
    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppBar(),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 35.0, vertical: 30),
              child: Column(
                children: [
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: MainContainer(
                          selectedColor: (selectedGender == Gender.male)
                              ? Colors.transparent
                              : AppColors.containerColor,
                          child: TextIconWidget(Icons.male, 'male', () {
                            selectedGender = Gender.male;
                            setState(() {});
                          }),
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Expanded(
                        child: MainContainer(
                            selectedColor: (selectedGender == Gender.female)
                                ? Colors.transparent
                                : AppColors.containerColor,
                            child: TextIconWidget(Icons.female, 'female', () {
                              selectedGender = Gender.female;
                              setState(() {});
                            })),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Expanded(
                    flex: 6,
                    child: MainContainer(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            'HEIGHT',
                            style: AppTextStyle.grey20Shade400,
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  (height.toInt()).toString(),
                                  style: AppTextStyle.white56Bold,
                                ),
                                Text(
                                  'cm',
                                  style: TextStyle(color: Colors.grey.shade300),
                                )
                              ]),
                          //SliderTheme
                          SliderTheme(
                            data: SliderThemeData(
                              activeTrackColor: Colors.white,
                              inactiveTrackColor: Colors.grey,
                              thumbColor: Colors.pink,
                              trackHeight: 1,
                              thumbShape:
                                  RoundSliderThumbShape(enabledThumbRadius: 15),
                              overlayColor: Colors.pink.withOpacity(0.25),
                            ),
                            child: Slider(
                              onChanged: (double value) {
                                setState(() {
                                  height = value;
                                });
                              },
                              value: height,
                              min: 40,
                              max: 220,
                            ),
                          ),

                          /*Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                print('Hello');
                              },
                              child: Text(
                                'Hello World!',
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),*/
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Expanded(
                    flex: 5,
                    child: Row(
                      children: [
                        IncDecWidget(
                            title: 'weight',
                            number: '$weight',
                            decrementFunction: () {
                              if (weight > 40) {
                                weight--;
                                setState(() {});
                              }
                            },
                            incrementFunction: () {
                              if (weight < 140) {
                                weight++;
                                setState(() {});
                              }
                            }),
                        const SizedBox(
                          width: 5,
                        ),
                        IncDecWidget(
                            title: 'age',
                            number: '$age',
                            decrementFunction: () {
                              if (age > 3) {
                                age--;
                                setState(() {});
                              } else {
                                print('The Age is less than 4');
                              }
                            },
                            incrementFunction: () {
                              if (age < 110) {
                                age++;
                                setState(() {});
                              }
                            }),
                      ],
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
                  builder: (context2) => ResultPage(
                    height: height,
                    weight: weight,
                  ),
                ),
              );
            },
            color: AppColors.projectPinkColor,
            height: 80,
            minWidth: double.infinity,
            child: Text(
              'CALCULATE YOUR BMI',
              style: AppTextStyle.white20LetterSpacing,
            ),
          ),
        ],
      ),
    );
  }
}

enum Gender { male, female }
