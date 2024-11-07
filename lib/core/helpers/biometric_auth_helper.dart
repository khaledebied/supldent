import 'package:local_auth/local_auth.dart';

/// This class provides reusable biometric authentication functionality.
class BiometricAuthHelper {
  BiometricAuthHelper._();

  static BiometricAuthHelper get instance => BiometricAuthHelper._();
  final LocalAuthentication _auth = LocalAuthentication();

  Future<bool> isBiometricAvailable() async {
    try {
      return await _auth.canCheckBiometrics && await _auth.isDeviceSupported();
    } catch (e) {
      print("Error checking biometric availability: $e");
      return false;
    }
  }

  Future<bool> authenticateWithBiometrics() async {
    try {
      if (!await isBiometricAvailable()) {
        print("Biometrics not available on this device.");
        return false;
      }
      return await _auth.authenticate(
          localizedReason: 'Please authenticate to continue',
          biometricOnly: false,
          stickyAuth: true,
          useErrorDialogs: true);
    } catch (e) {
      // Handle errors during authentication (e.g., user canceled).
      print("Biometric authentication failed: $e");
      return false;
    }
  }

  Future<String> getBiometricType() async {
    try {
      final List<BiometricType> availableBiometrics =
          await _auth.getAvailableBiometrics();
      print("Available biometrics: $availableBiometrics");
      if (availableBiometrics.isEmpty) {
        return "";
      }
      if (availableBiometrics.contains(BiometricType.fingerprint)) {
        return "Fingerprint".toUpperCase();
      } else if (availableBiometrics.contains(BiometricType.face)) {
        return "Face".toUpperCase();
      } else {
        return "Unknown";
      }
    } catch (e) {
      return "BiometricType.unknown";
    }
  }

  /// Check if the user has activated biometric authentication and store it in storage.
}
