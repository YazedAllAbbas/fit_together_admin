import 'package:fit_together_admin/service/trainer_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();

  var gender = "".obs;
  var experience = "".obs;
  var showPassword = false.obs;
  var isSubmitting = false.obs;

  final TrainerService _trainerService = TrainerService();

  String? validateName(String? value) {
    if (value == null || value.trim().length < 3) {
      return "Name must be at least 3 characters";
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || !GetUtils.isEmail(value)) return "Enter valid email";
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null ||
        value.length != 10 ||
        !value.startsWith("09") ||
        !GetUtils.isNumericOnly(value)) {
      return "Phone must be 10 digits and start with 09";
    }
    return null;
  }

  void toggleShowPassword() {
    showPassword.value = !showPassword.value;
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;

    if (gender.value.isEmpty) {
      Get.snackbar("Error", "Please select gender");
      return;
    }
    if (experience.value.isEmpty) {
      Get.snackbar("Error", "Please select experience level");
      return;
    }

    isSubmitting.value = true;

    final res = await _trainerService.addTrainer(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
      phone: phoneController.text.trim(),
      gender: gender.value,
      experience: experience.value,
    );

    isSubmitting.value = false;

    if (res.statusCode == 200 || res.statusCode == 201) {
      Get.snackbar("Success", "Trainer registered successfully!");
      clearForm();
    } else {
      Get.snackbar("Error", res.statusText ?? "Failed to register");
    }
  }

  void clearForm() {
    firstNameController.clear();
    lastNameController.clear();
    emailController.clear();
    passwordController.clear();
    phoneController.clear();
    gender.value = "";
    experience.value = "";
  }
}
