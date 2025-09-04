import 'package:fit_together_admin/models/FoodModel.dart';
import 'package:fit_together_admin/models/Restaurant.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/meal_model.dart';

class MealController extends GetxController {
  var meals = <Meal>[].obs;
  var isLoading = false.obs;

  var selectedFoods = <Food>[].obs;

  var restaurants = <Restaurant>[].obs;
  var selectedRestaurants = <Restaurant>[].obs;

  var selectedMeals = <Meal>[].obs;

  final String baseUrl = "https://mohammedmoh.pythonanywhere.com/health";

  void toggleFoodSelection(Food food) {
    if (selectedFoods.contains(food)) {
      selectedFoods.remove(food);
    } else {
      selectedFoods.add(food);
    }
  }

  void toggleRestaurantSelection(Restaurant res) {
    if (selectedRestaurants.contains(res)) {
      selectedRestaurants.remove(res);
    } else {
      selectedRestaurants.add(res);
    }
  }

  Future<void> fetchRestaurants() async {
    var url = Uri.parse("$baseUrl/listofretaurant/");
    try {
      var response = await http.get(url);
      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);
        restaurants.value =
            data.map((json) => Restaurant.fromJson(json)).toList();
      }
    } catch (e) {
      print("Error fetching restaurants: $e");
    }
  }

  Future<void> fetchMeals() async {
    var url = Uri.parse(
        "https://mohammedmoh.pythonanywhere.com/health/healthy-meals/");
    try {
      isLoading.value = true;
      var response = await http.get(url);
      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);
        meals.value = data.map((json) => Meal.fromJson(json)).toList();
      } else {
        meals.clear();
      }
    } catch (e) {
      print("Error fetching meals: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void toggleMealSelection(Meal meal) {
    if (selectedMeals.contains(meal)) {
      selectedMeals.remove(meal);
    } else {
      selectedMeals.add(meal);
    }
  }

  Future<bool> addMeal({
    required String name,
    required String description,
    required String price,
    required List<int> ingredients,
  }) async {
    var url = Uri.parse("$baseUrl/create_meal/");
    var restaurantIds = selectedRestaurants.map((r) => r.id).toList();

    var response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "description": description,
        "ingredients": ingredients,
        "price": price,
        "restaurant": restaurantIds,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    }
    return false;
  }
}
