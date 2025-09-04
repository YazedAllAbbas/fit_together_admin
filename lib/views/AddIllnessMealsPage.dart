import 'package:fit_together_admin/controller/IllnessFoodController.dart';
import 'package:fit_together_admin/service/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddIllnessFoodPage extends StatelessWidget {
  AddIllnessFoodPage({super.key});

  final TextEditingController sourceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final c = Get.put(IllnessFoodController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        title: const Text(
          "Add Illness & Foods",
          style: TextStyle(color: AppColor.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (c.isLoadingFoods.value) {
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

                    // Foods to Avoid
                    const Text("Foods to Avoid",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      onPressed: () => _showFoodsDialog(context, c),
                      icon: const Icon(
                        Icons.restaurant,
                        color: AppColor.primaryColor,
                      ),
                      label: const Text(
                        "Select Foods to Avoid",
                        style: TextStyle(color: AppColor.primaryColor),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: c.foodsToAvoid
                          .map((f) => Chip(
                                label: Text(f),
                                backgroundColor: Colors.red[200],
                                deleteIcon: const Icon(Icons.close),
                                onDeleted: () => c.foodsToAvoid.remove(f),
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
                              hintText: "Enter the source",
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
                          icon: const Icon(Icons.add),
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
                              .map((s) => Container(
                                    margin: const EdgeInsets.only(bottom: 2),
                                    child: ListTile(
                                      tileColor: Colors.grey[100],
                                      title: Text(s),
                                      trailing: IconButton(
                                        icon: const Icon(Icons.close),
                                        onPressed: () => c.removeSource(s),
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
                              onPressed: () => c.submitIllnessFood(),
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

  void _showFoodsDialog(BuildContext context, IllnessFoodController c) {
    final selectedFoods = c.foodsToAvoid.toSet();

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(builder: (context, setState) {
        return AlertDialog(
          title: const Text(
            "Select Foods to Avoid",
            style: TextStyle(color: AppColor.primaryColor),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: c.allFoods.map((food) {
                return CheckboxListTile(
                  value: selectedFoods.contains(food.name),
                  title: Text(food.name),
                  activeColor: Colors.red,
                  onChanged: (val) {
                    setState(() {
                      if (val == true) {
                        selectedFoods.add(food.name);
                      } else {
                        selectedFoods.remove(food.name);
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
                c.foodsToAvoid.value = selectedFoods.toList();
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
