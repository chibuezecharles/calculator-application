import 'package:get/get.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:flutter/material.dart';

class BasicCalculatorController extends GetxController {
  var input = ''.obs;

  void onButtonClick(String value) {
    if (value == "C") {
      input.value = "";
    } else if (value == "⌫") {
      if (input.isNotEmpty) {
        input.value = input.value.substring(0, input.value.length - 1);
      }
    } else if (value == "=") {
      try {
        final exp = input.value.replaceAll("x", "*").replaceAll("÷", "/");
        Parser p = Parser();
        Expression expression = p.parse(exp);
        ContextModel cm = ContextModel();
        double eval = expression.evaluate(EvaluationType.REAL, cm);

        // Show result in Snackbar
        Get.snackbar(
          "Result",
          eval.toString(),
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.blue.shade100,
          colorText: Colors.black,
          margin: const EdgeInsets.all(12),
        );
      } catch (e) {
        Get.snackbar(
          "Error",
          "Invalid expression",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade300,
          colorText: Colors.white,
        );
      }
    } else {
      input.value += value;
    }
  }
}
