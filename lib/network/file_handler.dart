import 'dart:io';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';
import 'package:http/http.dart' as http;
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class FileToUpload {
  String fileName;
  String filePath;

  FileToUpload({required this.fileName, required this.filePath});
}

class FileWithStatus {
  FileToUpload? file;
  String message;
  bool status;

  FileWithStatus({this.file, required this.message, required this.status});
}

class MultipleFilesWithStatus {
  List<String>? filePath;
  String message;
  bool status;

  MultipleFilesWithStatus({
    this.filePath,
    required this.message,
    required this.status,
  });
}

class FileHandler {
  static Future<FileWithStatus> pickFile({
    List<String>? allowedExtensions,
    required maxFileSizeInBytes,
    required maxFileSizeInMB,
    bool isImage = false,
  }) async {
    try {
      String? filePath;
      String? fileName;

      if (isImage) {
        final ImagePicker picker = ImagePicker();
        final XFile? image = await picker.pickImage(
          source: ImageSource.gallery,
        );
        if (image != null) {
          filePath = image.path;
          fileName = image.name;
        }
      } else {
        // Use file_picker for other files
        FilePickerResult? result = await FilePicker.platform.pickFiles(
          type: allowedExtensions != null ? FileType.custom : FileType.any,
          allowedExtensions: allowedExtensions,
        );
        if (result != null && result.files.single.path != null) {
          PlatformFile pickedFile = result.files.single;
          filePath = pickedFile.path;
          fileName = pickedFile.name;
        }
      }

      // Common logic for processing the selected file
      if (filePath != null && fileName != null) {
        FileToUpload fileToUpload = FileToUpload(
          fileName: fileName,
          filePath: filePath,
        );

        File file = File(fileToUpload.filePath);
        int fileSize = await file.length();
        final double fileSizeInMB = fileSize / maxFileSizeInBytes;

        if (fileSizeInMB > maxFileSizeInMB) {
          return FileWithStatus(
            file: null,
            message: "File size exceeds the ${maxFileSizeInMB}MB limit",
            status: false,
          );
        } else {
          return FileWithStatus(
            file: fileToUpload,
            message: "File picked successfully",
            status: true,
          );
        }
      } else {
        return FileWithStatus(
          file: null,
          message: "No file selected",
          status: false,
        );
      }
    } catch (error) {
      return FileWithStatus(
        file: null,
        message: "Error in uploading File",
        status: false,
      );
    }
  }

  static Future<MultipleFilesWithStatus> pickMultipleFiles({
    required maxFileSizeInBytes,
  }) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowMultiple: true,
        compressionQuality: 75,
        allowedExtensions: [
          'heic',
          'jpg',
          'jpeg',
          'png',
          'mp4',
          'mov',
          'avi',
          'mkv',
        ],
      );
      if (result == null) {
        return MultipleFilesWithStatus(
          message: "No Images Selected",
          status: false,
        );
      }
      if (result.files.isNotEmpty) {
        double totalSizeInBytes = 0;
        for (PlatformFile file in result.files) {
          totalSizeInBytes += file.size;
        }
        final totalSizeInMB = totalSizeInBytes / maxFileSizeInBytes;
        if (totalSizeInMB > 10) {
          return MultipleFilesWithStatus(
            message: "Size exceeds the limit",
            status: false,
          );
        } else {
          return MultipleFilesWithStatus(
            filePath: result.files.map((file) => file.path!).toList(),
            message: "File picked successfully",
            status: true,
          );
        }
      } else {
        return MultipleFilesWithStatus(
          message: "No Images Selected",
          status: false,
        );
      }
    } catch (error) {
      return MultipleFilesWithStatus(
        message: "Error in uploading Images",
        status: false,
      );
    }
  }

  static Future<FileWithStatus> downloadFile({
    required String fileUrl,
    required String fileName,
  }) async {
    try {
      final response = await http.get(Uri.parse(fileUrl));
      if (response.statusCode == 200) {
        String? localFilePath;
        if (Platform.isAndroid) {
          File? downloadedFile = await FileDownloader.downloadFile(
            methodType: DownloadRequestMethodType.get,
            url: fileUrl,
            name: fileName,
            onDownloadError: (String error) {
              print('DOWNLOAD ERROR: $error');
            },
          );
          if (downloadedFile != null) {
            return FileWithStatus(
              message: "File downloaded successfully",
              status: true,
            );
          } else {
            return FileWithStatus(
              message: "Failed to download file",
              status: false,
            );
          }
        } else if (Platform.isIOS) {
          final directory = await getApplicationDocumentsDirectory();
          localFilePath = "${directory.path}/$fileName";
        }
        if (localFilePath == null) {
          return FileWithStatus(
            message: "Failed to download file",
            status: false,
          );
        } else {
          final file = File(localFilePath);
          await file.writeAsBytes(response.bodyBytes);
          return FileWithStatus(
            message: "File downloaded successfully",
            status: true,
          );
        }
      } else {
        return FileWithStatus(
          message: "Failed to download file",
          status: false,
        );
      }
    } catch (e) {
      return FileWithStatus(message: "Failed to download file", status: false);
    }
  }

  static Future<FileWithStatus> downloadPdf({
    required http.StreamedResponse streamedResponse,
    required String fileName,
  }) async {
    try {
      String? localFilePath;
      if (Platform.isAndroid) {
        localFilePath = "/storage/emulated/0/Download/$fileName";
      } else if (Platform.isIOS) {
        final directory = await getApplicationDocumentsDirectory();
        localFilePath = "${directory.path}/$fileName";
      }
      http.Response response = await http.Response.fromStream(streamedResponse);
      if (localFilePath != null) {
        final file = File(localFilePath);
        await file.writeAsBytes(response.bodyBytes, flush: true);
        return FileWithStatus(
          status: true,
          message: "File Downloaded successfully",
        );
      } else {
        return FileWithStatus(
          message: "Failed to download file",
          status: false,
        );
      }
    } catch (error) {
      return FileWithStatus(message: "Failed to download file", status: false);
    }
  }
}
