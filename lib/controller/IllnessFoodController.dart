import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/FoodModel.dart';
import '../models/IllnessFood.dart';

class IllnessFoodController extends GetxController {
  var isLoadingFoods = false.obs;
  var isSubmitting = false.obs;

  var allFoods = <Food>[].obs;
  var foodsToAvoid = <String>[].obs;
  var sources = <String>[].obs;
  var illnessNameController = "".obs;

  final String baseUrl = "https://mohammedmoh.pythonanywhere.com";

  @override
  void onInit() {
    super.onInit();
    fetchFoods();
  }

  Future<void> fetchFoods() async {
    try {
      isLoadingFoods.value = true;
      final url = Uri.parse("$baseUrl/health/foods/");
      final response = await http.get(url);
      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);
        allFoods.value = data.map((e) => Food.fromJson(e)).toList();
      }
    } finally {
      isLoadingFoods.value = false;
    }
  }

  void addSource(String source) {
    if (source.trim().isNotEmpty) {
      sources.add(source.trim());
    }
  }

  void removeSource(String source) {
    sources.remove(source);
  }

  Future<void> submitIllnessFood() async {
    if (illnessNameController.value.trim().isEmpty ||
        foodsToAvoid.isEmpty ||
        sources.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    final illnessFood = IllnessFood(
      illness: illnessNameController.value.trim(),
      foodsToAvoid: foodsToAvoid.toList(),
      sources: sources.toList(),
    );

    isSubmitting.value = true;
    final uri = Uri.parse("$baseUrl/illnesses/addillnesses/");

    final body = jsonEncode(IllnessFood.toJsonList([illnessFood]));

    final response = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: body,
    );

    isSubmitting.value = false;

    if (response.statusCode == 200 || response.statusCode == 201) {
      Get.snackbar("Success", "Illness added successfully");
      illnessNameController.value = "";
      foodsToAvoid.clear();
      sources.clear();
    } else {
      Get.snackbar("Error", "Failed to add illness: ${response.body}");
    }
  }
}
