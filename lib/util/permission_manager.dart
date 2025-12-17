import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:traders_talk/util/ui_helper.dart';

class PermissionManager {
  static DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

  static Future<bool> requestCallPermissions() async {
    Map<Permission, PermissionStatus> permissions = await [
      Permission.microphone,
      Permission.phone,
    ].request();

    return permissions[Permission.camera] == PermissionStatus.granted &&
        permissions[Permission.microphone] == PermissionStatus.granted;
  }

  static Future<bool> checkCallPermission() async {
    final statuses = Future.wait([
      Permission.microphone.status,
      Permission.phone.status,
    ]);
    return (await statuses).every((element) => element.isGranted);
  }

  static Future<bool> checkFilePickingPermissionStatus() async {
    PermissionStatus status;
    if (Platform.isAndroid) {
      final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      bool isEqualAndAboveAPI33 = androidInfo.version.sdkInt >= 33;
      status = isEqualAndAboveAPI33
          ? await Permission.photos.status
          : await Permission.storage.status;
    } else {
      status = await Permission.photos.status;
    }
    return Platform.isAndroid
        ? status == PermissionStatus.granted ||
              status == PermissionStatus.limited ||
              status == PermissionStatus.provisional
        : Platform.isIOS
        ? status == PermissionStatus.granted ||
              status == PermissionStatus.limited ||
              status == PermissionStatus.provisional
        : false;
  }

  // static Future<bool> requestFilePickingPermission() async {
  //   try {
  //     PermissionStatus status;
  //     if (Platform.isAndroid) {
  //       final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
  //       bool isEqualAndAboveAPI33 = androidInfo.version.sdkInt >= 33;
  //       status =
  //           isEqualAndAboveAPI33
  //               ? await Permission.photos.request()
  //               : await Permission.storage.request();
  //       if (status.isGranted || status.isLimited || status.isProvisional) {
  //         return true;
  //       }
  //       if (status.isPermanentlyDenied) {
  //         UiHelper.showSnackBar(
  //           'Storage permission permanently denied. Please enable it from app settings.',
  //         );
  //         await openAppSettings();
  //         return false;
  //       }
  //       if (status.isDenied) {
  //         UiHelper.showSnackBar('Storage permission denied.');
  //         return false;
  //       }
  //     } else if (Platform.isIOS) {
  //       PermissionStatus status = await Permission.photos.request();
  //       if (status.isGranted || status.isLimited || status.isProvisional) {
  //         return true;
  //       }
  //       if (status.isPermanentlyDenied) {
  //         UiHelper.showSnackBar(
  //           'Photos permission permanently denied. Please enable it from app settings.',
  //         );
  //         await openAppSettings();
  //         return false;
  //       }
  //       if (status.isDenied) {
  //         UiHelper.showSnackBar('Photos permission denied.');
  //         status = await Permission.photos.request();
  //         return false;
  //       }
  //     }
  //     return false;
  //   } catch (error) {
  //     return false;
  //   }
  // }

  static Future<bool> requestMixedFilePermission() async {
    try {
      List<Permission> permissionsToRequest = [];

      if (Platform.isIOS) {
        permissionsToRequest.add(Permission.photos);
      } else if (Platform.isAndroid) {
        final androidInfo = await DeviceInfoPlugin().androidInfo;
        if (androidInfo.version.sdkInt >= 33) {
          // Android 13+ requires READ_MEDIA permissions for media + storage for docs.
          permissionsToRequest.addAll([
            Permission.photos, // Images/videos
            Permission.videos,
            Permission.audio, // If audio files are possible
            Permission.storage, // For general documents
          ]);
        } else {
          // Older versions use storage for everything + photos for safety.
          permissionsToRequest.addAll([Permission.storage, Permission.photos]);
        }
      }

      // Request all at once
      Map<Permission, PermissionStatus> statuses = await permissionsToRequest
          .request();

      // Check if key permissions are granted (photos or storage)
      bool granted = statuses.entries.any(
        (entry) =>
            (entry.key == Permission.photos ||
                entry.key == Permission.storage) &&
            (entry.value.isGranted || entry.value.isLimited),
      );

      if (!granted) {
        bool isPermanentlyDenied = statuses.entries.any(
          (entry) => entry.value.isPermanentlyDenied,
        );
        if (isPermanentlyDenied) {
          UiHelper.showSnackBar(
            'Permission permanently denied. Please enable it from app settings.',
          );
          await openAppSettings();
        } else {
          UiHelper.showSnackBar('Permission denied.');
        }
      }

      return granted;
    } catch (error) {
      print('Error requesting permissions: $error');
      return false;
    }
  }
}
