// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../routes/app_pages.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         centerTitle: true,
//         leading: const Icon(Icons.menu, color: Colors.black),
//         title: const Text(
//           "EMI CALCULATOR",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.black,
//           ),
//         ),
//       ),

//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 🔹 Top Banner
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [Colors.blue, Colors.indigo],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: const [
//                         Text(
//                           "EMI Loan Calculator",
//                           style: TextStyle(
//                             fontSize: 20,
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: 8),
//                         Text(
//                           "Start Now",
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.white70,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Image.asset(
//                     "assets/images/banner_wallet.png", // your top banner image
//                     height: 70,
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 20),

//             // 🔹 Loan Calculator Section
//             const Text(
//               "Loan calculator",
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 12),

//             GridView.count(
//               physics: const NeverScrollableScrollPhysics(),
//               shrinkWrap: true,
//               crossAxisCount: 2,
//               crossAxisSpacing: 12,
//               mainAxisSpacing: 12,
//               childAspectRatio: 1.2,
//               children: [
//                 _buildCard(
//                   title: "Advance EMI Calculator",
//                   image: "assets/images/calc.png",
//                   color: Colors.orange.shade100,
//                   route: Routes.advanceEmi,
//                 ),
//                 _buildCard(
//                   title: "Compare Loan",
//                   image: "assets/images/compare.png",
//                   color: Colors.blue.shade100,
//                   route: Routes.loanComparison,
//                 ),
//                 _buildCard(
//                   title: "Interest Loan",
//                   image: "assets/images/interest.png",
//                   color: Colors.purple.shade100,
//                   route: null,
//                 ),
//                 _buildCard(
//                   title: "Loan Tenure Calculator",
//                   image: "assets/images/tenure.png",
//                   color: Colors.lightBlue.shade100,
//                   route: Routes.loanTenure,
//                 ),
//                 _buildCard(
//                   title: "Loan Amount",
//                   image: "assets/images/money.png",
//                   color: Colors.green.shade100,
//                   route: null,
//                 ),
//               ],
//             ),

//             const SizedBox(height: 20),

//             // 🔹 Loan Profile Calculator Section
//             const Text(
//               "Loan Profile Calculator",
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 12),

//             GridView.count(
//               physics: const NeverScrollableScrollPhysics(),
//               shrinkWrap: true,
//               crossAxisCount: 3,
//               crossAxisSpacing: 12,
//               mainAxisSpacing: 12,
//               childAspectRatio: 0.9,
//               children: [
//                 _buildCard(
//                   title: "Create Loan Profile",
//                   image: "assets/images/create_profile.png",
//                   color: Colors.blue.shade100,
//                   route: null,
//                 ),
//                 _buildCard(
//                   title: "View Loan Profile",
//                   image: "assets/images/view_profile.png",
//                   color: Colors.amber.shade100,
//                   route: null,
//                 ),
//                 _buildCard(
//                   title: "Loan Eligibility",
//                   image: "assets/images/eligibility.png",
//                   color: Colors.purple.shade100,
//                   route: null,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // 🔹 Reusable Card Widget
//   Widget _buildCard({
//     required String title,
//     required String image,
//     required Color color,
//     String? route,
//   }) {
//     return InkWell(
//       onTap: route != null ? () => Get.toNamed(route) : null,
//       child: Container(
//         decoration: BoxDecoration(
//           color: color,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Expanded(
//               child: Image.asset(image, fit: BoxFit.contain),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black87,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/basic_calculator_controller.dart';

// class BasicCalculatorScreen extends StatelessWidget {
//   const BasicCalculatorScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(BasicCalculatorController());

//     Widget buildButton(String text, Color color) {
//       return GestureDetector(
//         onTap: () => controller.onButtonClick(text),
//         child: Container(
//           margin: const EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             color: Colors.grey.shade200,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Center(
//             child: Text(
//               text,
//               style: TextStyle(
//                 fontSize: 28,
//                 fontWeight: FontWeight.bold,
//                 color: color,
//               ),
//             ),
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Basic Calculator"),
//         backgroundColor: Colors.orange,
//       ),
//       body: Column(
//         children: [
//           // Display area
//           Obx(() => Container(
//                 alignment: Alignment.centerRight,
//                 padding: const EdgeInsets.all(24),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     Text(controller.input.value,
//                         style: const TextStyle(
//                             fontSize: 22, color: Colors.black87)),
//                     const SizedBox(height: 10),
//                     Text(controller.result.value,
//                         style: const TextStyle(
//                             fontSize: 36,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black)),
//                   ],
//                 ),
//               )),

//           // Buttons (now full screen)
//           Expanded(
//             child: Column(
//               children: [
//                 Expanded(
//                   child: Row(
//                     children: [
//                       Expanded(child: buildButton("C", Colors.orange)),
//                       Expanded(child: buildButton("=", Colors.orange)),
//                       Expanded(child: Container()),
//                       Expanded(child: Container()),
//                     ],
//                   ),
//                 ),
//                 Expanded(
//                   child: Row(
//                     children: [
//                       Expanded(child: buildButton("1", Colors.black87)),
//                       Expanded(child: buildButton("2", Colors.black87)),
//                       Expanded(child: buildButton("3", Colors.black87)),
//                       Expanded(child: buildButton("+", Colors.orange)),
//                     ],
//                   ),
//                 ),
//                 Expanded(
//                   child: Row(
//                     children: [
//                       Expanded(child: buildButton("4", Colors.black87)),
//                       Expanded(child: buildButton("5", Colors.black87)),
//                       Expanded(child: buildButton("6", Colors.black87)),
//                       Expanded(child: buildButton("-", Colors.orange)),
//                     ],
//                   ),
//                 ),
//                 Expanded(
//                   child: Row(
//                     children: [
//                       Expanded(child: buildButton("7", Colors.black87)),
//                       Expanded(child: buildButton("8", Colors.black87)),
//                       Expanded(child: buildButton("9", Colors.black87)),
//                       Expanded(child: buildButton("x", Colors.orange)),
//                     ],
//                   ),
//                 ),
//                 Expanded(
//                   child: Row(
//                     children: [
//                       Expanded(child: buildButton(".", Colors.black87)),
//                       Expanded(child: buildButton("0", Colors.black87)),
//                       Expanded(child: buildButton("⌫", Colors.orange)),
//                       Expanded(child: buildButton("÷", Colors.orange)),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/advance_emi_controller.dart';

// class AdvanceEmiCalculatorScreen extends StatelessWidget {
//   const AdvanceEmiCalculatorScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(AdvanceEmiController());

//     InputDecoration fieldDecoration(String hint) => InputDecoration(
//           hintText: hint,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           filled: true,
//           fillColor: Colors.white,
//         );

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "ADVANCE EMI CALCULATOR",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         leading: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: CircleAvatar(
//           backgroundColor: Colors.blue.shade100, // circular bg color
//           child: IconButton(
//             icon: const Icon(Icons.arrow_back, color: Colors.blue),
//             onPressed: () => Get.back(),
//           ),
//         ),
//       ),

//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             // Loan Amount
//             const Text("Loan Amount",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 6),
//             TextField(
//               controller: controller.loanController,
//               keyboardType: TextInputType.number,
//               decoration: fieldDecoration("₹10000"),
//             ),
//             const SizedBox(height: 16),

//             // Interest %
//             const Text("Interest %",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 6),
//             TextField(
//               controller: controller.interestController,
//               keyboardType: TextInputType.number,
//               decoration: fieldDecoration("6.2%"),
//             ),
//             const SizedBox(height: 16),

//             // Time Duration + Radio
//             Row(
//               children: [
//                 const Text("Time Duration",
//                     style:
//                         TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//                 const SizedBox(width: 20),
//                 Obx(() => Row(
//                       children: [
//                         Radio<String>(
//                           value: "Years",
//                           groupValue: controller.durationType.value,
//                           onChanged: (value) =>
//                               controller.durationType.value = value!,
//                         ),
//                         const Text("Years"),
//                         const SizedBox(width: 10),
//                         Radio<String>(
//                           value: "Months",
//                           groupValue: controller.durationType.value,
//                           onChanged: (value) =>
//                               controller.durationType.value = value!,
//                         ),
//                         const Text("Months"),
//                       ],
//                     )),
//               ],
//             ),
//             TextField(
//               controller: controller.durationController,
//               keyboardType: TextInputType.number,
//               decoration: fieldDecoration("4"),
//             ),
//             const SizedBox(height: 16),

//             // Fees and Charges
//             const Text("Fees and Charges %",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 6),
//             TextField(
//               controller: controller.feesController,
//               keyboardType: TextInputType.number,
//               decoration: fieldDecoration("1%"),
//             ),
//             const SizedBox(height: 50),

//             // Calculate Button
//             ElevatedButton(
//               onPressed: () => controller.calculateEMI(context),
//               style: ElevatedButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 backgroundColor: Colors.blue,
//               ),
//               child: const Text(
//                 "Calculate",
//                 style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white),
//               ),
//             ),

//             // Result Card
//             Obx(() => controller.result.value.isNotEmpty
//                 ? Padding(
//                     padding: const EdgeInsets.only(top: 20),
//                     child: Card(
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12)),
//                       elevation: 4,
//                       child: Padding(
//                         padding: const EdgeInsets.all(16.0),
//                         child: Text(
//                           controller.result.value,
//                           style: const TextStyle(
//                               fontSize: 18, fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                     ),
//                   )
//                 : const SizedBox.shrink()),
//           ],
//         ),
//       ),
//     );
//   }
// }



// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class AdvanceEmiController extends GetxController {
//   // Text controllers
//   final loanController = TextEditingController();
//   final interestController = TextEditingController();
//   final durationController = TextEditingController();
//   final feesController = TextEditingController();

//   // Duration type (Years / Months)
//   var durationType = "Years".obs;

//   // Result observable
//   var result = "".obs;

//   void calculateEMI(BuildContext context) {
//     final loan = double.tryParse(loanController.text) ?? 0.0;
//     final interest = double.tryParse(interestController.text) ?? 0.0;
//     final duration = double.tryParse(durationController.text) ?? 0.0;
//     final fees = double.tryParse(feesController.text) ?? 0.0;

//     if (loan <= 0 || interest <= 0 || duration <= 0) {
//       Get.snackbar("Error", "Please enter valid input values",
//           backgroundColor: Colors.redAccent,
//           colorText: Colors.white,
//           snackPosition: SnackPosition.BOTTOM);
//       return;
//     }

//     // EMI Formula
//     double monthlyInterest = interest / 12 / 100;
//     double months = durationType.value == "Years" ? duration * 12 : duration;
//     double emi = (loan * monthlyInterest * pow(1 + monthlyInterest, months)) /
//         (pow(1 + monthlyInterest, months) - 1);

//     // Add fees as percentage
//     emi += (emi * fees / 100);

//     result.value = "Your EMI is: ₹${emi.toStringAsFixed(2)}";
//   }

//   @override
//   void onClose() {
//     loanController.dispose();
//     interestController.dispose();
//     durationController.dispose();
//     feesController.dispose();
//     super.onClose();
//   }
// }



// import 'package:get/get.dart';
// import 'package:math_expressions/math_expressions.dart';

// class BasicCalculatorController extends GetxController {
//   var input = ''.obs;
//   var result = '0'.obs;

//   void onButtonClick(String value) {
//     if (value == "C") {
//       input.value = "";
//       result.value = "0";
//     } else if (value == "⌫") {
//       if (input.isNotEmpty) {
//         input.value = input.value.substring(0, input.value.length - 1);
//       }
//     } else if (value == "=") {
//       try {
//         final exp = input.value.replaceAll("x", "*").replaceAll("÷", "/");
//         Parser p = Parser();
//         Expression expression = p.parse(exp);
//         ContextModel cm = ContextModel();
//         double eval = expression.evaluate(EvaluationType.REAL, cm);
//         result.value = eval.toString();
//       } catch (e) {
//         result.value = "Error";
//       }
//     } else {
//       input.value += value;
//     }
//   }
// }
