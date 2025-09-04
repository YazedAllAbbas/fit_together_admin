import 'package:fit_together_admin/models/IllnessExercise.dart';
import 'package:fit_together_admin/service/ExerciseService.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class IllnessExerciseController extends GetxController {
  final ExerciseService _service = ExerciseService();

  var allExercises = <String>[].obs; // كل أسماء التمارين
  var exercisesToAvoid = <String>[].obs;
  var saferAlternatives = <String>[].obs;

  var illnessNameController = "".obs;
  var sources = <String>[].obs;

  var isLoadingExercises = false.obs;
  var isSubmitting = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllExercises();
  }

  Future<void> fetchAllExercises() async {
    try {
      isLoadingExercises.value = true;
      final uri = Uri.parse(
          "https://mohammedmoh.pythonanywhere.com/exercises/listexercises/");
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        allExercises.value =
            data.map<String>((e) => e["name"] as String).toList();
      } else {
        Get.snackbar("Error", "Failed to load exercises");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadingExercises.value = false;
    }
  }

  void toggleAvoid(String exercise) {
    if (exercisesToAvoid.contains(exercise)) {
      exercisesToAvoid.remove(exercise);
    } else {
      exercisesToAvoid.add(exercise);
    }
  }

  void toggleSafe(String exercise) {
    if (saferAlternatives.contains(exercise)) {
      saferAlternatives.remove(exercise);
    } else {
      saferAlternatives.add(exercise);
    }
  }

  void addSource(String source) {
    if (source.trim().isNotEmpty) sources.add(source.trim());
  }

  void removeSource(String source) {
    sources.remove(source);
  }

  Future<void> submitIllnessExercise() async {
    if (illnessNameController.value.isEmpty) {
      Get.snackbar("Error", "Please enter illness name");
      return;
    }

    if (exercisesToAvoid.isEmpty && saferAlternatives.isEmpty) {
      Get.snackbar("Error", "Please select at least one exercise");
      return;
    }

    isSubmitting.value = true;

    final illnessExercise = IllnessExercise(
      illness: illnessNameController.value,
      exercisesToAvoid: exercisesToAvoid,
      saferAlternatives: saferAlternatives,
      sources: sources,
    );

    final response = await _service.addIllnessExercise(illnessExercise);

    isSubmitting.value = false;

    if (response.statusCode == 200 || response.statusCode == 201) {
      Get.snackbar("Success", "Illness added successfully!");
      illnessNameController.value = "";
      exercisesToAvoid.clear();
      saferAlternatives.clear();
      sources.clear();
    } else {
      Get.snackbar("Error", "Failed (${response.statusCode})");
    }
  }
}
