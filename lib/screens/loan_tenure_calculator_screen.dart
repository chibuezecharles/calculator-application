import 'package:flutter/material.dart';

class LoanTenureCalculatorScreen extends StatelessWidget {
  const LoanTenureCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Loan Tenure Calculator")),
      body: const Center(
        child: Text("Loan Tenure Calculator UI Placeholder", style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
