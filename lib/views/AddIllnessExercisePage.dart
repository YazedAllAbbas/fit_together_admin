import 'package:fit_together_admin/controller/IllnessExerciseController.dart';
import 'package:fit_together_admin/service/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddIllnessExercisePage extends StatelessWidget {
  AddIllnessExercisePage({super.key});

  final TextEditingController sourceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final c = Get.put(IllnessExerciseController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        title: const Text(
          "Add Illness & Exercises",
          style: TextStyle(color: AppColor.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (c.isLoadingExercises.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Illness Name
                    TextField(
                      decoration: const InputDecoration(
                        labelText: "Illness Name",
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (val) => c.illnessNameController.value = val,
                    ),
                    const SizedBox(height: 20),

                    // Exercises to Avoid
                    const Text("Exercises to Avoid",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      onPressed: () => _showExercisesDialog(context, c),
                      icon: const Icon(
                        Icons.fitness_center,
                        color: AppColor.primaryColor,
                      ),
                      label: const Text(
                        "Select Exercises to Avoid",
                        style: TextStyle(color: AppColor.primaryColor),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: c.exercisesToAvoid
                          .map((e) => Chip(
                                label: Text(e),
                                backgroundColor: Colors.red[200],
                                deleteIcon: const Icon(Icons.close),
                                onDeleted: () => c.exercisesToAvoid.remove(e),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 20),

                    // Sources
                    const Text("Sources",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: sourceController,
                            decoration: const InputDecoration(
                              hintText: "Enter the source ",
                              border: OutlineInputBorder(),
                            ),
                            onSubmitted: (val) {
                              c.addSource(val);
                              sourceController.clear();
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(
                            Icons.add,
                          ),
                          onPressed: () {
                            c.addSource(sourceController.text);
                            sourceController.clear();
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Obx(() => Column(
                          children: c.sources
                              .map((source) => Container(
                                    margin: const EdgeInsets.only(bottom: 2),
                                    child: ListTile(
                                      tileColor: Colors.grey[100],
                                      title: Text(source),
                                      trailing: IconButton(
                                        icon: const Icon(Icons.close),
                                        onPressed: () => c.removeSource(source),
                                      ),
                                    ),
                                  ))
                              .toList(),
                        )),
                    const SizedBox(height: 30),

                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: c.isSubmitting.value
                          ? const Center(child: CircularProgressIndicator())
                          : ElevatedButton(
                              onPressed: () {
                                // safer alternatives = كل التمارين باستثناء الممنوعة
                                c.saferAlternatives.value = c.allExercises
                                    .where(
                                        (e) => !c.exercisesToAvoid.contains(e))
                                    .toList();
                                c.submitIllnessExercise();
                              },
                              child: const Text(
                                "Submit Illness",
                                style: TextStyle(
                                    fontSize: 18, color: AppColor.primaryColor),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  void _showExercisesDialog(BuildContext context, IllnessExerciseController c) {
    final selectedExercises = c.exercisesToAvoid.toSet();

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(builder: (context, setState) {
        return AlertDialog(
          title: const Text(
            "Select Exercises to Avoid",
            style: TextStyle(color: AppColor.primaryColor),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: c.allExercises.map((exercise) {
                return CheckboxListTile(
                  value: selectedExercises.contains(exercise),
                  title: Text(exercise),
                  activeColor: Colors.red,
                  onChanged: (val) {
                    setState(() {
                      if (val == true) {
                        selectedExercises.add(exercise);
                      } else {
                        selectedExercises.remove(exercise);
                      }
                    });
                  },
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                c.exercisesToAvoid.value = selectedExercises.toList();
                Navigator.pop(context);
              },
              child: const Text(
                "Confirm",
                style: TextStyle(color: AppColor.primaryColor),
              ),
            ),
          ],
        );
      }),
    );
  }
}
