import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class LocationService extends GetxService {
  // Check and request location permissions
  Future<bool> checkPermissions() async {
    try {
      bool serviceEnabled;
      LocationPermission permission;

      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar("Location Error", "GPS location services are disabled on your device.");
        return false;
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar("Permission Denied", "Location permissions are required to track the vehicle.");
          return false;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar("Permission Denied", "Location permissions are permanently denied. Enable them in settings.");
        return false;
      }

      return true;
    } catch (e) {
      Get.snackbar("Location Error", "Failed to check or request location permissions: $e");
      Get.log("Location permission error: $e");
      return false;
    }
  }

  // Stream location updates for the driver
  Stream<Position> getLocationStream() {
    const LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10, // Update location every 10 meters
    );
    return Geolocator.getPositionStream(locationSettings: locationSettings);
  }

  // Get current one-shot location
  Future<Position?> getCurrentLocation() async {
    final hasPermission = await checkPermissions();
    if (!hasPermission) return null;
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
