import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/advance_emi_controller.dart';

class AdvanceEmiCalculatorScreen extends StatelessWidget {
  const AdvanceEmiCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdvanceEmiController());

    InputDecoration fieldDecoration(String hint) => InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.white,
        );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "ADVANCE EMI CALCULATOR",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: Colors.blue.shade100, // circular bg color
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.blue),
            onPressed: () => Get.back(),
          ),
        ),
      ),

      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Loan Amount
            const Text("Loan Amount",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            TextField(
              controller: controller.loanController,
              keyboardType: TextInputType.number,
              decoration: fieldDecoration("₹10000"),
            ),
            const SizedBox(height: 16),

            // Interest %
            const Text("Interest %",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            TextField(
              controller: controller.interestController,
              keyboardType: TextInputType.number,
              decoration: fieldDecoration("6.2%"),
            ),
            const SizedBox(height: 16),

            // Time Duration + Radio
            Row(
              children: [
                const Text("Time Duration",
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(width: 20),
                Obx(() => Row(
                      children: [
                        Radio<String>(
                          value: "Years",
                          groupValue: controller.durationType.value,
                          onChanged: (value) =>
                              controller.durationType.value = value!,
                        ),
                        const Text("Years"),
                        const SizedBox(width: 10),
                        Radio<String>(
                          value: "Months",
                          groupValue: controller.durationType.value,
                          onChanged: (value) =>
                              controller.durationType.value = value!,
                        ),
                        const Text("Months"),
                      ],
                    )),
              ],
            ),
            TextField(
              controller: controller.durationController,
              keyboardType: TextInputType.number,
              decoration: fieldDecoration("4"),
            ),
            const SizedBox(height: 16),

            // Fees and Charges
            const Text("Fees and Charges %",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            TextField(
              controller: controller.feesController,
              keyboardType: TextInputType.number,
              decoration: fieldDecoration("1%"),
            ),
            const SizedBox(height: 50),

            // Calculate Button
            ElevatedButton(
              onPressed: () => controller.calculateEMI(context),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                backgroundColor: Colors.blue,
              ),
              child: const Text(
                "Calculate",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
            ),

            // Result Card
            Obx(() => controller.result.value.isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      elevation: 4,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          controller.result.value,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
