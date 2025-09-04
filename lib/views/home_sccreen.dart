import 'package:fit_together_admin/service/app_colors.dart';
import 'package:fit_together_admin/views/AddExerciseScreen.dart';
import 'package:fit_together_admin/views/AddIllnessExercisePage.dart';
import 'package:fit_together_admin/views/AddIllnessMealsPage.dart';
import 'package:fit_together_admin/views/AddRestaurantPage.dart';
import 'package:fit_together_admin/views/TrainerRegisterPage.dart';
import 'package:fit_together_admin/views/add_food_screen.dart';
import 'package:fit_together_admin/views/add_meal_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _buildDashboardCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                AppColor.primaryColor.withOpacity(0.9),
                AppColor.primaryColor.withOpacity(0.6)
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: AppColor.white),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColor.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        title: const Text(
          "Fit Together Admin",
          style: TextStyle(color: AppColor.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            double maxWidth = 250;

            return GridView(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: maxWidth,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1,
              ),
              children: [
                _buildDashboardCard(
                  icon: Icons.person_add, // 👤 مدرب
                  title: "Add Coach",
                  onTap: () => Get.to(const TrainerRegisterPage()),
                ),
                _buildDashboardCard(
                  icon: Icons.fitness_center, // 🏋️ تمرين
                  title: "Add Exercise",
                  onTap: () => Get.to(AddExercisePage()),
                ),
                _buildDashboardCard(
                  icon: Icons.restaurant, // 🍽️ مطعم
                  title: "Add Restaurant",
                  onTap: () => Get.to(AddRestaurantPage()),
                ),
                _buildDashboardCard(
                  icon: Icons.healing, // 🩺 مرض وتمارين
                  title: "Illness Exercise",
                  onTap: () => Get.to(AddIllnessExercisePage()),
                ),
                _buildDashboardCard(
                  icon: Icons.fastfood, // 🍔 أكل
                  title: "Add Food",
                  onTap: () => Get.to(AddFoodScreen()),
                ),
                _buildDashboardCard(
                  icon: Icons.restaurant_menu, // 🍲 وجبة
                  title: "Add Meal",
                  onTap: () => Get.to(AddMealScreen()),
                ),
                _buildDashboardCard(
                  icon: Icons.local_hospital, // 🏥 مرض وأكل
                  title: "Illness Foods",
                  onTap: () => Get.to(AddIllnessFoodPage()),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
