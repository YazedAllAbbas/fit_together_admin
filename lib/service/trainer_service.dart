import 'package:get/get.dart';
import 'crud.dart';

class TrainerService {
  final Crud crud = Crud(baseUrl: "https://mohammedmoh.pythonanywhere.com");

  Future<Response> addTrainer({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String phone,
    required String gender,
    required String experience,
  }) async {
    final response = await crud.postData("/register/", {
      "first_name": firstName,
      "last_name": lastName,
      "username": "$firstName $lastName",
      "email": email,
      "password": password,
      "user_type": "coach",
      "illnesses": [],
      "latitude": 1.33434,
      "longitude": 0.474663,
      "phone": phone,
      "gender": gender,
      "weight": 87.5,
      "height": 180.6,
      "experianse_level": experience,
    });

    return response;
  }
}
