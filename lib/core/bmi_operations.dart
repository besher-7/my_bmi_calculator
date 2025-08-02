import 'dart:math' as math;

import 'package:flutter/material.dart';

class BMIOperations {
  double? bmiValue;
  //--Additional For Solution 1
  String? myState;
  String? myAdvice;
  Color? myColor;

  void calculateBMI(int weight, double height) {
    bmiValue = weight / math.pow((height / 100), 2);
    getInfo();
  }

  //------Solution1

  void getInfo() {
    if (bmiValue! < 18.5) {
      myState = 'UNDER WEIGHT';
      myAdvice = 'Take Care and eat more to increase your weight.';
      myColor = Colors.orange;
    } else if (bmiValue! > 25) {
      myState = 'OVER WEIGHT';
      myAdvice = 'Take Care and do more sports.';
      myColor = Colors.red;
    } else {
      myState = 'NORMAL';
      myAdvice = 'You have a normal body weight good job!';
      myColor = Colors.green;
    }
  }

  //-------- Solution2

  String getState() {
    if (bmiValue! < 18.5) {
      return 'UNDER WEIGHT';
    } else if (bmiValue! > 25) {
      return 'OVER WEIGHT';
    } else {
      return 'NORMAL';
    }
  }

  String getAdvice() {
    if (bmiValue! < 18.5) {
      return 'Take Care and eat more to increase your weight.';
    } else if (bmiValue! > 25) {
      return 'Take Care and do more sports.';
    } else {
      return 'You have a normal body weight good job!';
    }
  }

  Color getColor() {
    if (bmiValue! < 18.5) {
      return Colors.orange;
    } else if (bmiValue! > 25) {
      return Colors.red;
    } else {
      return Colors.green;
    }
  }
}
