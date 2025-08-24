import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_pages.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: const Icon(Icons.menu, color: Colors.black),
        title: const Text(
          "EMI CALCULATOR",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Top Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.indigo],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "EMI Loan Calculator",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () => Get.toNamed(Routes.advanceEmi),
                          child: const Text("Start Now"),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.account_balance_wallet, 
                    size: 60,
                    color: Colors.white,
                  ),
                ],
              ),

            ),
            const SizedBox(height: 20),

            // 🔹 Loan Calculator Section
            const Text(
              "Loan Calculator",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            GridView.count(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2,
              children: [
                _buildCard(
                  title: "Advance EMI Calculator",
                  icon: Icons.calculate,
                  color: Colors.orange.shade100,
                  route: Routes.advanceEmi,
                ),
                _buildCard(
                  title: "Compare Loan",
                  icon: Icons.balance,
                  color: Colors.blue.shade100,
                  route: Routes.loanComparison,
                ),
                _buildCard(
                  title: "Interest Loan",
                  icon: Icons.trending_up,
                  color: Colors.purple.shade100,
                  route: null,
                ),
                _buildCard(
                  title: "Loan Tenure Calculator",
                  icon: Icons.timer,
                  color: Colors.lightBlue.shade100,
                  route: Routes.loanTenure,
                ),
                _buildCard(
                  title: "Loan Amount",
                  icon: Icons.attach_money,
                  color: Colors.green.shade100,
                  route: null,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🔹 Loan Profile Calculator Section
            const Text(
              "Loan Profile Calculator",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            GridView.count(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
              children: [
                _buildCard(
                  title: "Create Loan Profile",
                  icon: Icons.person_add,
                  color: Colors.blue.shade100,
                  route: null,
                ),
                _buildCard(
                  title: "View Loan Profile",
                  icon: Icons.person,
                  color: Colors.amber.shade100,
                  route: null,
                ),
                _buildCard(
                  title: "Loan Eligibility",
                  icon: Icons.assignment_turned_in,
                  color: Colors.purple.shade100,
                  route: null,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🔹 Bottom Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () => Get.toNamed(Routes.basicCalculator),
              child: const Text("Open Basic Calculator"),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Reusable Card Widget
  Widget _buildCard({
    required String title,
    required IconData icon,
    required Color color,
    String? route,
  }) {
    return InkWell(
      onTap: route != null ? () => Get.toNamed(route) : null,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.black87),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
