import 'package:fit_together_admin/models/FoodModel.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class FoodController extends GetxController {
  var foods = <Food>[].obs;
  var isLoading = false.obs;

  final String baseUrl = "https://mohammedmoh.pythonanywhere.com/health";

  @override
  void onInit() {
    super.onInit();
    fetchFoods();
  }

  Future<void> fetchFoods() async {
    try {
      isLoading.value = true;
      var url = Uri.parse("$baseUrl/foods/");
      var response = await http.get(url);
      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);
        foods.value = data.map((e) => Food.fromJson(e)).toList();
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> addFood(String name, String calories) async {
    var url = Uri.parse("$baseUrl/add_food/");
    var response = await http.post(url, body: {
      "name": name,
      "calories": calories,
    });
    if (response.statusCode == 200 || response.statusCode == 201) {
      fetchFoods();
      return true;
    }
    return false;
  }
}
