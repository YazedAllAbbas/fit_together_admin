import 'dart:io';
import 'package:fit_together_admin/controller/ExerciseController.dart';
import 'package:file_picker/file_picker.dart';
import 'package:fit_together_admin/service/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddExercisePage extends StatelessWidget {
  const AddExercisePage({super.key});

  final List<String> allMuscleSections = const [
    'Biceps',
    'Deltoids',
    'Forearm Muscles',
    'Pectoralis',
    'Rectus Abdominis',
    'Obliques',
    'Latissimus Dorsi',
    'Trapezius',
    'Quadriceps',
    'Hamstrings',
  ];

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ExerciseController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        title: const Text(
          'Add Exercise',
          style: TextStyle(color: AppColor.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Obx(
                () => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Create New Exercise',
                      style: TextStyle(
                          color: AppColor.primaryColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 16),

                    // Exercise Name
                    TextField(
                      controller: c.nameController,
                      decoration: const InputDecoration(
                        labelText: "Exercise Name",
                        prefixIcon: Icon(Icons.fitness_center),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Muscle Group Dropdown
                    DropdownButtonFormField<String>(
                      value: c.muscleGroup.value.isEmpty
                          ? null
                          : c.muscleGroup.value,
                      decoration: const InputDecoration(
                        labelText: "Muscle Group",
                        prefixIcon: Icon(Icons.group_work),
                      ),
                      items: allMuscleSections
                          .map((muscle) => DropdownMenuItem(
                                value: muscle,
                                child: Text(muscle),
                              ))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) c.muscleGroup.value = val;
                      },
                    ),
                    const SizedBox(height: 12),

                    // Description
                    TextField(
                      controller: c.descriptionController,
                      decoration: const InputDecoration(
                        labelText: "Description",
                        prefixIcon: Icon(Icons.description),
                      ),
                      maxLines: 3,
                    ),
                    const SizedBox(height: 12),

                    // Select Video Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          FilePickerResult? result =
                              await FilePicker.platform.pickFiles(
                            type: FileType.video,
                          );
                          if (result != null &&
                              result.files.single.path != null) {
                            c.videoFile = File(result.files.single.path!);
                            Get.snackbar(
                              "Selected",
                              "Video file selected successfully!",
                            );
                          } else {
                            Get.snackbar("Error", "No video selected");
                          }
                        },
                        icon: const Icon(
                          Icons.video_file,
                          color: AppColor.primaryColor,
                        ),
                        label: const Text(
                          "Select Video",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColor.primaryColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    Obx(
                      () => SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed:
                              c.isSubmitting.value ? null : c.addExercise,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          child: c.isSubmitting.value
                              ? const SizedBox(
                                  height: 18,
                                  width: 18,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2))
                              : const Text("Add Exercise",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: AppColor.primaryColor,
                                      fontSize: 16)),
                        ),
                      ),
                    ),
                    // Submit button
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
