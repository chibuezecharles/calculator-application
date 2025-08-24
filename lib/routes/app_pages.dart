import 'package:get/get.dart';
import '../screens/home_screen.dart';
import '../screens/basic_calculator_screen.dart';
import '../screens/advance_emi_calculator_screen.dart';
import '../screens/loan_comparison_screen.dart';
import '../screens/loan_tenure_calculator_screen.dart';

part 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(name: Routes.home, page: () => const HomeScreen()),
    GetPage(name: Routes.basicCalculator, page: () => const BasicCalculatorScreen()),
    GetPage(name: Routes.advanceEmi, page: () => const AdvanceEmiCalculatorScreen()),
    GetPage(name: Routes.loanComparison, page: () => const LoanComparisonScreen()),
    GetPage(name: Routes.loanTenure, page: () => const LoanTenureCalculatorScreen()),
  ];
}
