import 'package:get/get.dart';
import 'package:math_expressions/math_expressions.dart';

class BasicCalculatorController extends GetxController {
  var input = ''.obs;
  var result = '0'.obs;

  void onButtonClick(String value) {
    if (value == "C") {
      input.value = "";
      result.value = "0";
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
        result.value = eval.toString();
      } catch (e) {
        result.value = "Error";
      }
    } else {
      input.value += value;
    }
  }
}
