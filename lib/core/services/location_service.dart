import 'dart:io';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart' as flutter_image_compress;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/api_endpoints.dart';
import '../utils/logger.dart';
import 'api_service.dart';

class ImageService {
  final Ref ref;
  final ImagePicker _picker = ImagePicker();

  ImageService(this.ref);

  /*
  |--------------------------------------------------------------------------
  | PICK IMAGE (Camera or Gallery)
  |--------------------------------------------------------------------------
  */

  Future<File?> pickImage({required ImageSource source}) async {
    try {
      final picked = await _picker.pickImage(
        source: source,
        imageQuality: 90,
      );

      if (picked == null) return null;

      return File(picked.path);
    } catch (e, stackTrace) {
      CivilianLogger.error(
        "Image picking failed",
        tag: "IMAGE_SERVICE",
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  /*
  |--------------------------------------------------------------------------
  | COMPRESS IMAGE
  |--------------------------------------------------------------------------
  */

  Future<File> compressImage(File file) async {
    try {
      final dir = await getTemporaryDirectory();
      final targetPath = path.join(
        dir.path,
        "compressed_${DateTime.now().millisecondsSinceEpoch}.jpg",
      );

      final compressedFile =
          await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        targetPath,
        quality: 75,
        minWidth: 1024,
        minHeight: 1024,
      );

      if (compressedFile == null) return file;

      CivilianLogger.debug(
        "Image compressed successfully",
        tag: "IMAGE_SERVICE",
      );

      return File(compressedFile.path);
    } catch (e, stackTrace) {
      CivilianLogger.warning(
        "Image compression failed, using original",
        tag: "IMAGE_SERVICE",
      );
      return file;
    }
  }

  /*
  |--------------------------------------------------------------------------
  | UPLOAD IMAGE TO BACKEND
  |--------------------------------------------------------------------------
  */

  Future<String?> uploadImage(File file) async {
    try {
      final api = ref.read(apiServiceProvider).client;

      final compressedFile = await compressImage(file);

      final formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(
          compressedFile.path,
          filename: path.basename(compressedFile.path),
        ),
      });

      final response = await api.post(
        ApiEndpoints.uploadImage,
        data: formData,
      );

      CivilianLogger.info(
        "Image uploaded successfully",
        tag: "IMAGE_SERVICE",
      );

      return response.data["url"];
    } catch (e, stackTrace) {
      CivilianLogger.error(
        "Image upload failed",
        tag: "IMAGE_SERVICE",
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  /*
  |--------------------------------------------------------------------------
  | FULL PIPELINE: PICK → COMPRESS → UPLOAD
  |--------------------------------------------------------------------------
  */

  Future<String?> pickAndUpload({
    required ImageSource source,
  }) async {
    final file = await pickImage(source: source);
    if (file == null) return null;

    return await uploadImage(file);
  }
}

/*
|--------------------------------------------------------------------------
| RIVERPOD PROVIDER
|--------------------------------------------------------------------------
*/

final imageServiceProvider = Provider<ImageService>((ref) {
  return ImageService(ref);
});