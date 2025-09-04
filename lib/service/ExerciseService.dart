// ExerciseService.dart
import 'dart:convert';
import 'dart:io';
import 'package:fit_together_admin/models/IllnessExercise.dart';
import 'package:http/http.dart' as http;
import 'crud.dart';

class ExerciseService {
  final Crud crud = Crud(baseUrl: "https://render-project1-qyk2.onrender.com");

  Future<http.StreamedResponse> addExerciseWithVideo({
    required String name,
    required String muscleGroup,
    required String description,
    required File videoFile,
  }) async {
    var uri = Uri.parse("${crud.baseUrl}/exercises/add-exercise-with-video/");

    var request = http.MultipartRequest("POST", uri);

    request.fields["name"] = name;
    request.fields["muscle_group"] = muscleGroup;
    request.fields["description"] = description;

    request.files.add(
      await http.MultipartFile.fromPath("video", videoFile.path),
    );

    var response = await request.send();
    return response;
  }

  Future<http.Response> addIllnessExercise(
      IllnessExercise illnessExercise) async {
    final uri = Uri.parse(
        "https://mohammedmoh.pythonanywhere.com/illnesses/addillnesses_exercises/");
    final response = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(illnessExercise.toJsonList()),
    );
    return response;
  }
}
