import 'package:permission_handler/permission_handler.dart';

class PermissionUtils {
  static Future<bool> requestPhotoPermission() async {
    PermissionStatus status;
    
    // On Android 13+ (API 33), we use photos permission
    // Otherwise, we use storage permission
    if (await Permission.photos.isRestricted) {
      status = await Permission.photos.request();
    } else {
      status = await Permission.storage.request();
    }

    if (status.isGranted) return true;
    
    if (status.isPermanentlyDenied) {
      openAppSettings();
    }
    
    return false;
  }

  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    if (status.isGranted) return true;
    
    if (status.isPermanentlyDenied) {
      openAppSettings();
    }
    
    return false;
  }
}
