import 'package:flutter/services.dart';
import 'package:local_auth/error_codes.dart' as auth_error;
import 'package:local_auth/local_auth.dart';

class AuthService {
  final LocalAuthentication localAuth = LocalAuthentication();

  Future<bool> authenticateLocally() async {
    bool isAuthenticated = false;

    try {
      final canCheckBiometrics = await localAuth.canCheckBiometrics;
      final isSupported = await localAuth.isDeviceSupported();
      final availableBiometrics = await localAuth.getAvailableBiometrics();

      print("Can check biometrics: $canCheckBiometrics");
      print("Device is supported: $isSupported");
      print("Available biometrics: $availableBiometrics");

      if (availableBiometrics.contains(BiometricType.face)) {
        print("✅ Face Lock is available.");
      } else {
        print("❌ Face Lock is NOT available.");
      }

      isAuthenticated = await localAuth.authenticate(
        localizedReason: 'Authenticate using Face or Fingerprint',
        options: const AuthenticationOptions(
          useErrorDialogs: true,
          stickyAuth: true,
        ),
      );
    } on PlatformException catch (e) {
      if (e.code == auth_error.notAvailable) {
        print("Biometric not available.");
      } else if (e.code == auth_error.lockedOut ||
          e.code == auth_error.permanentlyLockedOut) {
        print("Biometric locked due to too many failed attempts.");
      } else {
        print("Authentication error: ${e.code}");
      }
    } catch (e) {
      print("Unexpected error: $e");
    }

    return isAuthenticated;
  }
}
