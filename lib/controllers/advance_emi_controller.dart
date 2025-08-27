import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdvanceEmiController extends GetxController {
  final loanController = TextEditingController();
  final interestController = TextEditingController();
  final durationController = TextEditingController();
  final feesController = TextEditingController();

  var durationType = "Years".obs;

  void calculateEMI(BuildContext context) {
    final loan = double.tryParse(loanController.text) ?? 0.0;
    final interest = double.tryParse(interestController.text) ?? 0.0;
    final duration = double.tryParse(durationController.text) ?? 0.0;
    final fees = double.tryParse(feesController.text) ?? 0.0;

    if (loan <= 0 || interest <= 0 || duration <= 0) {
      Get.snackbar(
        "Error",
        "Please enter valid input values",
        backgroundColor: Colors.red.shade300,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(12),
      );
      return;
    }

    double monthlyInterest = interest / 12 / 100;
    double months = durationType.value == "Years" ? duration * 12 : duration;
    double emi = (loan * monthlyInterest * pow(1 + monthlyInterest, months)) /
        (pow(1 + monthlyInterest, months) - 1);

    emi += (emi * fees / 100);

    // Show result in Snackbar
    Get.snackbar(
      "EMI Calculation",
      "Your EMI is: ₹${emi.toStringAsFixed(2)}",
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green.shade100,
      colorText: Colors.black,
      margin: const EdgeInsets.all(12),
    );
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
