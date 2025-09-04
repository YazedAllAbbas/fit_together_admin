import 'package:get/get.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class RestaurantService {
  final String baseUrl = "https://mohammedmoh.pythonanywhere.com/health";

  Future<http.Response> addRestaurant({
    required String name,
    required String location,
    required double latitude,
    required double longitude,
  }) async {
    final uri = Uri.parse("$baseUrl/create_restaurant/");
    final body = jsonEncode({
      "name": name,
      "location": location,
      "latitude": latitude,
      "longitude": longitude,
    });

    return await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: body,
    );
  }
}
