import 'package:fit_together_admin/controller/food_controller.dart';
import 'package:fit_together_admin/service/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddFoodScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController caloriesController = TextEditingController();

  final FoodController foodController = Get.put(FoodController());

  AddFoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        title: const Text(
          'Add Food',
          style: TextStyle(color: AppColor.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            //  Food Name
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Food Name",
                prefixIcon: const Icon(Icons.fastfood),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            //  Calories
            TextField(
              controller: caloriesController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Calories",
                prefixIcon: const Icon(Icons.local_fire_department),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),

            //  Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  String name = nameController.text.trim();
                  String calories = caloriesController.text.trim();

                  if (name.isEmpty || calories.isEmpty) {
                    Get.snackbar("Error", "All fields are required",
                        backgroundColor: Colors.redAccent,
                        colorText: Colors.white);
                    return;
                  }

                  bool success = await foodController.addFood(name, calories);

                  if (success) {
                    Get.snackbar("Success", "Food added successfully",
                        backgroundColor: Colors.green, colorText: Colors.white);
                    nameController.clear();
                    caloriesController.clear();
                  } else {
                    Get.snackbar("Error", "Failed to add food",
                        backgroundColor: Colors.redAccent,
                        colorText: Colors.white);
                  }
                },
                style: ElevatedButton.styleFrom(
                  elevation: 4,
                  // backgroundColor: AppColor.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Save",
                  style: TextStyle(fontSize: 18, color: AppColor.primaryColor),
                ),
              ),
            ),

            const SizedBox(height: 20),

            //  Foods List
            Expanded(
              child: Obx(() {
                if (foodController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (foodController.foods.isEmpty) {
                  return const Center(child: Text("No foods available yet."));
                }

                return ListView.builder(
                  itemCount: foodController.foods.length,
                  itemBuilder: (context, index) {
                    final food = foodController.foods[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: const Icon(Icons.fastfood,
                            color: AppColor.primaryColor),
                        title: Text(food.name),
                        subtitle: Text("${food.calories} cal"),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
