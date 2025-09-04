import 'package:fit_together_admin/controller/RestaurantController.dart';
import 'package:fit_together_admin/service/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddRestaurantPage extends StatelessWidget {
  const AddRestaurantPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(RestaurantController());
    final initialPosition = LatLng(35.5236, 35.7917); // مركز اللاذقية

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        title: const Text(
          'Add Restaurant',
          style: TextStyle(color: AppColor.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 8,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Obx(() => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Create New Restaurant",
                        style: TextStyle(
                            color: AppColor.primaryColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 16),

                      // Name
                      TextField(
                        decoration: const InputDecoration(
                          labelText: "Restaurant Name",
                          prefixIcon: Icon(Icons.restaurant),
                        ),
                        onChanged: (val) => c.name.value = val,
                      ),
                      const SizedBox(height: 12),

                      // Location
                      TextField(
                        decoration: const InputDecoration(
                          labelText: "Location",
                          prefixIcon: Icon(Icons.location_city),
                        ),
                        onChanged: (val) => c.location.value = val,
                      ),
                      const SizedBox(height: 12),

                      // Map
                      SizedBox(
                        height: 300,
                        child: GoogleMap(
                          initialCameraPosition:
                              CameraPosition(target: initialPosition, zoom: 12),
                          onTap: (pos) {
                            c.setMarkerPosition(pos);
                          },
                          markers: c.latitude.value != 0.0 &&
                                  c.longitude.value != 0.0
                              ? {
                                  Marker(
                                    markerId: const MarkerId("restaurant"),
                                    position: LatLng(
                                        c.latitude.value, c.longitude.value),
                                  )
                                }
                              : {},
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        c.latitude.value != 0.0
                            ? "Selected: (${c.latitude.value}, ${c.longitude.value})"
                            : "Tap on map to select location",
                      ),
                      const SizedBox(height: 16),

                      Obx(
                        () => SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed:
                                c.isSubmitting.value ? null : c.addRestaurant,
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            child: c.isSubmitting.value
                                ? const SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2))
                                : const Text("Add Restaurant",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: AppColor.primaryColor,
                                        fontSize: 16)),
                          ),
                        ),
                      ),
                      // Submit button
                    ],
                  )),
            ),
          ),
        ),
      ),
    );
  }
}
