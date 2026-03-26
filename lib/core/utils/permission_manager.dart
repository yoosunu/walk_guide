import 'package:permission_handler/permission_handler.dart';

class PermissionManager {
  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.status;

    if (status.isGranted) {
      return true;
    }

    final result = await Permission.camera.request();

    if (result.isGranted) {
      return true;
    } else {
      print("카메라 권한이 거부되었습니다.");
      return false;
    }
  }

  static Future<void> openSettingsIfPermanentlyDenied() async {
    if (await Permission.camera.isPermanentlyDenied) {
      openAppSettings();
    }
  }
}
