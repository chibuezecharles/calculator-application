import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdvanceEmiController extends GetxController {
  // Text controllers
  final loanController = TextEditingController();
  final interestController = TextEditingController();
  final durationController = TextEditingController();
  final feesController = TextEditingController();

  // Duration type (Years / Months)
  var durationType = "Years".obs;

  // Result observable
  var result = "".obs;

  void calculateEMI(BuildContext context) {
    final loan = double.tryParse(loanController.text) ?? 0.0;
    final interest = double.tryParse(interestController.text) ?? 0.0;
    final duration = double.tryParse(durationController.text) ?? 0.0;
    final fees = double.tryParse(feesController.text) ?? 0.0;

    if (loan <= 0 || interest <= 0 || duration <= 0) {
      Get.snackbar("Error", "Please enter valid input values",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    // EMI Formula
    double monthlyInterest = interest / 12 / 100;
    double months = durationType.value == "Years" ? duration * 12 : duration;
    double emi = (loan * monthlyInterest * pow(1 + monthlyInterest, months)) /
        (pow(1 + monthlyInterest, months) - 1);

    // Add fees as percentage
    emi += (emi * fees / 100);

    result.value = "Your EMI is: ₹${emi.toStringAsFixed(2)}";
  }

  @override
  void onClose() {
    loanController.dispose();
    interestController.dispose();
    durationController.dispose();
    feesController.dispose();
    super.onClose();
  }
}
