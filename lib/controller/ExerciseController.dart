import 'dart:io';
import 'package:get/get.dart';
import 'package:fit_together_admin/service/ExerciseService.dart';
import 'package:flutter/material.dart';

class ExerciseController extends GetxController {
  final ExerciseService _exerciseService = ExerciseService();

  var nameController = TextEditingController();
  var descriptionController = TextEditingController();
  var muscleGroup = "".obs;
  File? videoFile;
  var isSubmitting = false.obs;

  Future<void> addExercise() async {
    if (nameController.text.isEmpty ||
        muscleGroup.value.isEmpty ||
        descriptionController.text.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    if (videoFile == null) {
      Get.snackbar("Error", "Please select a video");
      return;
    }

    try {
      isSubmitting.value = true;
      Get.snackbar("Uploading", "Please wait...");

      final response = await _exerciseService.addExerciseWithVideo(
        name: nameController.text,
        muscleGroup: muscleGroup.value,
        description: descriptionController.text,
        videoFile: videoFile!,
      );

      isSubmitting.value = false;

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar("Success", "Exercise added successfully!");

        nameController.clear();
        descriptionController.clear();
        muscleGroup.value = "";
        videoFile = null;
      } else {
        Get.snackbar("Failed", "Status: ${response.statusCode}");
      }
    } catch (e) {
      isSubmitting.value = false;
      Get.snackbar("Error", e.toString());
    }
  }
}
