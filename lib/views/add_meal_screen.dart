// داخل AddMealScreen.dart
import 'package:fit_together_admin/controller/food_controller.dart';
import 'package:fit_together_admin/controller/meal_controller.dart';
import 'package:fit_together_admin/service/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddMealScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  final MealController mealController = Get.put(MealController());
  final FoodController foodController = Get.put(FoodController());

  AddMealScreen({super.key}) {
    // تحميل المطاعم عند بناء الشاشة
    mealController.fetchRestaurants();
  }

  void _openFoodSelectionDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(16),
          height: 400,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Select Foods",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryColor)),
              const Divider(),
              Expanded(
                child: Obx(() {
                  if (foodController.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (foodController.foods.isEmpty) {
                    return const Center(child: Text("No foods available"));
                  }
                  return ListView.builder(
                    itemCount: foodController.foods.length,
                    itemBuilder: (context, index) {
                      final food = foodController.foods[index];
                      return Obx(() {
                        bool isSelected = mealController.selectedFoods
                            .any((f) => f.id == food.id);
                        return CheckboxListTile(
                          value: isSelected,
                          onChanged: (value) {
                            mealController.toggleFoodSelection(food);
                          },
                          title: Text(food.name),
                          subtitle: Text("${food.calories} cal"),
                          activeColor: AppColor.primaryColor,
                          checkboxShape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        );
                      });
                    },
                  );
                }),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Done",
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _openRestaurantSelectionDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(16),
          height: 400,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Select Restaurants",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryColor)),
              const Divider(),
              Expanded(
                child: Obx(() {
                  if (mealController.restaurants.isEmpty) {
                    return const Center(
                        child: Text("No restaurants available"));
                  }
                  return ListView.builder(
                    itemCount: mealController.restaurants.length,
                    itemBuilder: (context, index) {
                      final res = mealController.restaurants[index];
                      return Obx(() {
                        bool isSelected = mealController.selectedRestaurants
                            .any((r) => r.id == res.id);
                        return CheckboxListTile(
                          value: isSelected,
                          onChanged: (value) {
                            mealController.toggleRestaurantSelection(res);
                          },
                          title: Text(res.name),
                          subtitle: Text(res.location),
                          activeColor: AppColor.primaryColor,
                          checkboxShape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        );
                      });
                    },
                  );
                }),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Done",
                      style: TextStyle(color: Colors.white, fontSize: 16)),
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
        title: const Text("Add Meal", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Meal Name
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: "Meal Name",
                    prefixIcon: const Icon(Icons.restaurant),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 16),

                // Description
                TextField(
                  controller: descriptionController,
                  decoration: InputDecoration(
                    labelText: "Description",
                    prefixIcon: const Icon(Icons.description),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 16),

                // Price
                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Price",
                    prefixIcon: const Icon(Icons.attach_money),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 16),

                // Select Foods
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _openFoodSelectionDialog,
                    icon: const Icon(Icons.fastfood,
                        color: AppColor.primaryColor),
                    label: const Text("Select Foods"),
                  ),
                ),
                const SizedBox(height: 16),

                // Select Restaurants
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _openRestaurantSelectionDialog,
                    icon: const Icon(Icons.store, color: AppColor.primaryColor),
                    label: const Text("Select Restaurants"),
                  ),
                ),
                const SizedBox(height: 16),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      String mealName = nameController.text.trim();
                      String mealDesc = descriptionController.text.trim();
                      String mealPrice = priceController.text.trim();

                      if (mealName.isEmpty ||
                          mealDesc.isEmpty ||
                          mealPrice.isEmpty ||
                          mealController.selectedFoods.isEmpty ||
                          mealController.selectedRestaurants.isEmpty) {
                        Get.snackbar("Error",
                            "All fields, foods, and restaurants are required",
                            backgroundColor: Colors.redAccent,
                            colorText: Colors.white);
                        return;
                      }

                      bool success = await mealController.addMeal(
                        name: mealName,
                        description: mealDesc,
                        price: mealPrice,
                        ingredients: mealController.selectedFoods
                            .map((f) => f.id)
                            .toList(),
                      );

                      if (success) {
                        Get.snackbar("Success", "Meal added successfully",
                            backgroundColor: Colors.green,
                            colorText: Colors.white);
                        nameController.clear();
                        descriptionController.clear();
                        priceController.clear();
                        mealController.selectedFoods.clear();
                        mealController.selectedRestaurants.clear();
                      } else {
                        Get.snackbar("Error", "Failed to add meal",
                            backgroundColor: Colors.redAccent,
                            colorText: Colors.white);
                      }
                    },
                    child: const Text(
                      "Save",
                      style: TextStyle(color: AppColor.primaryColor),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
