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
                      children: const [
                        Text(
                          "EMI Loan Calculator",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Start Now",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Image.asset(
                    "assets/images/banner_wallet.png", // your top banner image
                    height: 70,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Loan Calculator Section
            const Text(
              "Loan calculator",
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
                  image: "assets/images/calc.png",
                  color: Colors.orange.shade100,
                  route: Routes.advanceEmi,
                ),
                _buildCard(
                  title: "Compare Loan",
                  image: "assets/images/compare.png",
                  color: Colors.blue.shade100,
                  route: Routes.loanComparison,
                ),
                _buildCard(
                  title: "Interest Loan",
                  image: "assets/images/interest.png",
                  color: Colors.purple.shade100,
                  route: null,
                ),
                _buildCard(
                  title: "Loan Tenure Calculator",
                  image: "assets/images/tenure.png",
                  color: Colors.lightBlue.shade100,
                  route: Routes.loanTenure,
                ),
                _buildCard(
                  title: "Loan Amount",
                  image: "assets/images/money.png",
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
                  image: "assets/images/create_profile.png",
                  color: Colors.blue.shade100,
                  route: null,
                ),
                _buildCard(
                  title: "View Loan Profile",
                  image: "assets/images/view_profile.png",
                  color: Colors.amber.shade100,
                  route: null,
                ),
                _buildCard(
                  title: "Loan Eligibility",
                  image: "assets/images/eligibility.png",
                  color: Colors.purple.shade100,
                  route: null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Reusable Card Widget
  Widget _buildCard({
    required String title,
    required String image,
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
            Expanded(
              child: Image.asset(image, fit: BoxFit.contain),
            ),
            const SizedBox(height: 6),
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
