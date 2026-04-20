import 'package:geolocator/geolocator.dart';

// This service retrieves the user's current location using the Geolocator package.
// It checks if location services are enabled and ensures that the required
// permissions are granted before accessing the device's GPS location.

class LocationService {
  static Future<Position> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("فشل في الحصول على الموقع. يرجى تفعيل خدمات الموقع.");
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        "فشل في الحصول على الموقع. يرجى السماح بالوصول إلى الموقع من إعدادات التطبيق.",
      );
    }

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );
  }
}
