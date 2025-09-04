import 'package:fit_together_admin/controller/RegisterController.dart';
import 'package:fit_together_admin/service/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrainerRegisterPage extends StatelessWidget {
  const TrainerRegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(RegisterController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        title: const Text(
          'Trainer Registration',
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
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: c.formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Create Trainer Account',
                      style: TextStyle(
                          color: AppColor.primaryColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 16),

                    /// First + Last name
                    Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: TextFormField(
                              controller: c.firstNameController,
                              decoration: const InputDecoration(
                                labelText: 'First Name',
                                prefixIcon: Icon(Icons.person),
                              ),
                              textInputAction: TextInputAction.next,
                              validator: c.validateName,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: TextFormField(
                              controller: c.lastNameController,
                              decoration: const InputDecoration(
                                labelText: 'Last Name',
                                prefixIcon: Icon(Icons.person_outline),
                              ),
                              textInputAction: TextInputAction.next,
                              validator: c.validateName,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    /// Email
                    TextFormField(
                      controller: c.emailController,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.email),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: c.validateEmail,
                    ),

                    const SizedBox(height: 12),

                    /// Password
                    Obx(
                      () => TextFormField(
                        controller: c.passwordController,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock),
                          suffixIcon: IconButton(
                            onPressed: c.toggleShowPassword,
                            icon: Icon(
                              c.showPassword.value
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                        ),
                        obscureText: !c.showPassword.value,
                        textInputAction: TextInputAction.next,
                        validator: c.validatePassword,
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// Phone
                    TextFormField(
                      controller: c.phoneController,
                      decoration: const InputDecoration(
                        labelText: 'Phone',
                        hintText: '09xxxxxxxx',
                        prefixIcon: Icon(Icons.phone),
                      ),
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      validator: c.validatePhone,
                    ),

                    const SizedBox(height: 12),

                    /// Gender radio
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Gender',
                              style: TextStyle(
                                  // color: AppColor.primaryColor,
                                  fontWeight: FontWeight.w600)),
                          const SizedBox(height: 6),
                          Obx(
                            () => Row(
                              children: [
                                _genderRadio(c, 'Male', Icons.male),
                                const SizedBox(width: 8),
                                _genderRadio(c, 'Female', Icons.female),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// Experience dropdown
                    Obx(
                      () => DropdownButtonFormField<String>(
                        value: c.experience.value.isEmpty
                            ? null
                            : c.experience.value,
                        decoration: const InputDecoration(
                          labelText: 'Experience Level',
                          prefixIcon: Icon(Icons.bar_chart),
                        ),
                        items: const [
                          DropdownMenuItem(
                              value: 'beginner', child: Text('Beginner')),
                          DropdownMenuItem(
                              value: 'intermediate',
                              child: Text('Intermediate')),
                          DropdownMenuItem(
                              value: 'advanced', child: Text('Advanced')),
                        ],
                        onChanged: (v) {
                          if (v != null) c.experience.value = v;
                        },
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// Submit button
                    Obx(
                      () => SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: c.isSubmitting.value ? null : c.submit,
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
                              : const Text('Register',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: AppColor.primaryColor,
                                      fontSize: 16)),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'By registering you agree to our Terms and Conditions.',
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _genderRadio(RegisterController c, String value, IconData icon) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: value,
          groupValue: c.gender.value,
          onChanged: (v) {
            if (v != null) c.gender.value = v;
          },
        ),
        Icon(icon, size: 18),
        const SizedBox(width: 4),
        InkWell(
          onTap: () => c.gender.value = value,
          child: Text(value),
        ),
      ],
    );
  }
}
