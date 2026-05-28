import 'package:geolocator/geolocator.dart';

class LocationService {

  static Future<Position?> getCurrentLocation() async {

    bool serviceEnabled;
    LocationPermission permission;

    /// CHECK GPS
    serviceEnabled =
    await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      return null;
    }

    /// CHECK PERMISSION
    permission =
    await Geolocator.checkPermission();

    if (permission ==
        LocationPermission.denied) {

      permission =
      await Geolocator.requestPermission();

      if (permission ==
          LocationPermission.denied) {

        return null;
      }
    }

    if (permission ==
        LocationPermission.deniedForever) {

      return null;
    }

    /// GET LOCATION
    Position position =
    await Geolocator.getCurrentPosition(
      desiredAccuracy:
      LocationAccuracy.high,
    );

    return position;
  }
}