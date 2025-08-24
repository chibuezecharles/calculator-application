import 'package:flutter/material.dart';

class LoanComparisonScreen extends StatelessWidget {
  const LoanComparisonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Compare Loan")),
      body: const Center(
        child: Text("Loan Comparison UI Placeholder", style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
