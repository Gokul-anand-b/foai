import 'package:geolocator/geolocator.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class LocationService {
  static Future<Position?> getCurrentLocation() async {
    try {
      // Special handling for Web: lastKnown is unsupported
      if (kIsWeb) {
        LocationPermission webPerm = await Geolocator.checkPermission();
        if (webPerm == LocationPermission.denied) {
          webPerm = await Geolocator.requestPermission();
          if (webPerm == LocationPermission.denied) {
            throw Exception('Location permissions are denied');
          }
        }
        if (webPerm == LocationPermission.deniedForever) {
          throw Exception('Location permissions are permanently denied');
        }
        // Browser requires HTTPS or localhost for high accuracy
        final webPos = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
          timeLimit: const Duration(seconds: 20),
        );
        return webPos;
      }

      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        // Try to prompt user to enable and re-check
        await Geolocator.openLocationSettings();
        await Future.delayed(const Duration(seconds: 1));
        serviceEnabled = await Geolocator.isLocationServiceEnabled();
        if (!serviceEnabled) {
          // As a last resort, attempt to use last known (may be stale)
          final last = await Geolocator.getLastKnownPosition();
          if (last != null) return last;
          throw Exception('Location services are disabled');
        }
      }

      // Check location permission using Geolocator (works across platforms)
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permissions are denied');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception('Location permissions are permanently denied');
      }

      // Prefer a fast last known fix first
      Position? position = await Geolocator.getLastKnownPosition();
      if (position == null) {
        // Request a fresh, accurate reading with a sane timeout
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.best,
          timeLimit: Duration(seconds: 15),
        );

        // If still null or timeout, listen briefly for the first update
        position ??= await Geolocator.getPositionStream(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.best,
            distanceFilter: 0,
          ),
        ).first.timeout(const Duration(seconds: 10), onTimeout: () => throw Exception('Location timeout'));
      }

      return position;
    } catch (e) {
      print('Error getting location: $e');
      // Fallback: still return last known if available
      try {
        final last = kIsWeb ? null : await Geolocator.getLastKnownPosition();
        return last;
      } catch (_) {
        return null;
      }
    }
  }

  static Future<bool> requestLocationPermission() async {
    try {
      final permission = await Geolocator.requestPermission();
      return permission == LocationPermission.always || permission == LocationPermission.whileInUse;
    } catch (e) {
      print('Error requesting location permission: $e');
      return false;
    }
  }

  static Future<bool> isLocationPermissionGranted() async {
    try {
      final permission = await Geolocator.checkPermission();
      return permission == LocationPermission.always || permission == LocationPermission.whileInUse;
    } catch (e) {
      print('Error checking location permission: $e');
      return false;
    }
  }

  static Future<bool> isLocationServiceEnabled() async {
    try {
      // On web treat as enabled; browser prompts separately
      if (kIsWeb) return true;
      return await Geolocator.isLocationServiceEnabled();
    } catch (e) {
      print('Error checking location service: $e');
      return false;
    }
  }

  static Future<void> openLocationSettings() async {
    try {
      await Geolocator.openLocationSettings();
    } catch (e) {
      print('Error opening location settings: $e');
    }
  }

  static Future<void> openAppSettings() async {
    try {
      await Geolocator.openAppSettings();
    } catch (e) {
      print('Error opening app settings: $e');
    }
  }
}