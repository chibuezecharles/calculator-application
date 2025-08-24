import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/basic_calculator_controller.dart';

class BasicCalculatorScreen extends StatelessWidget {
  const BasicCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BasicCalculatorController());

    Widget buildButton(String text, Color color) {
      return GestureDetector(
        onTap: () => controller.onButtonClick(text),
        child: Container(
          margin: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Basic Calculator"),
        backgroundColor: Colors.orange,
      ),
      body: Column(
        children: [
          // Display area
          Obx(() => Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(controller.input.value,
                        style: const TextStyle(
                            fontSize: 22, color: Colors.black87)),
                    const SizedBox(height: 10),
                    Text(controller.result.value,
                        style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.black)),
                  ],
                ),
              )),

          // Buttons (now full screen)
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: buildButton("C", Colors.orange)),
                      Expanded(child: buildButton("=", Colors.orange)),
                      Expanded(child: Container()),
                      Expanded(child: Container()),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: buildButton("1", Colors.black87)),
                      Expanded(child: buildButton("2", Colors.black87)),
                      Expanded(child: buildButton("3", Colors.black87)),
                      Expanded(child: buildButton("+", Colors.orange)),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: buildButton("4", Colors.black87)),
                      Expanded(child: buildButton("5", Colors.black87)),
                      Expanded(child: buildButton("6", Colors.black87)),
                      Expanded(child: buildButton("-", Colors.orange)),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: buildButton("7", Colors.black87)),
                      Expanded(child: buildButton("8", Colors.black87)),
                      Expanded(child: buildButton("9", Colors.black87)),
                      Expanded(child: buildButton("x", Colors.orange)),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: buildButton(".", Colors.black87)),
                      Expanded(child: buildButton("0", Colors.black87)),
                      Expanded(child: buildButton("⌫", Colors.orange)),
                      Expanded(child: buildButton("÷", Colors.orange)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
