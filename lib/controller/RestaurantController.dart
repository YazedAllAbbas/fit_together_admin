import 'package:fit_together_admin/service/RestaurantService.dart';
import 'package:get/get.dart';

import 'package:google_maps_flutter/google_maps_flutter.dart';

class RestaurantController extends GetxController {
  var name = "".obs;
  var location = "".obs;
  var latitude = 0.0.obs;
  var longitude = 0.0.obs;
  var isSubmitting = false.obs;

  final RestaurantService _service = RestaurantService();

  Future<void> addRestaurant() async {
    if (name.value.isEmpty || location.value.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    if (latitude.value == 0.0 && longitude.value == 0.0) {
      Get.snackbar("Error", "Please select location on map");
      return;
    }

    try {
      isSubmitting.value = true;
      Get.snackbar("Uploading", "Please wait...");

      final res = await _service.addRestaurant(
        name: name.value,
        location: location.value,
        latitude: latitude.value,
        longitude: longitude.value,
      );

      isSubmitting.value = false;

      if (res.statusCode == 200 || res.statusCode == 201) {
        Get.snackbar("Success", "Restaurant added successfully!");
        name.value = "";
        location.value = "";
        latitude.value = 0.0;
        longitude.value = 0.0;
      } else {
        Get.snackbar("Error", "Failed (${res.statusCode})");
      }
    } catch (e) {
      isSubmitting.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  void setMarkerPosition(LatLng pos) {
    latitude.value = pos.latitude;
    longitude.value = pos.longitude;
  }
}
