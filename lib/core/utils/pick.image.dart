import 'dart:io';

import 'package:anu_app/core/services/toast.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerService {
  static final ImagePicker _picker = ImagePicker();

  static Future<List<File>?> selectMultipleImage() async {
    final List<XFile> pickedFiles = await _picker.pickMultiImage(
      imageQuality: 85,
    );

    if (pickedFiles.isEmpty) return null;

    if (pickedFiles.length > 8) {
      AppToast.error("Only 8 images allowed");
    }

    int limit = pickedFiles.length > 8 ? 8 : pickedFiles.length;

    List<File> finalImages = [];

    for (int i = 0; i < limit; i++) {
      finalImages.add(File(pickedFiles[i].path));
    }

    return finalImages.isEmpty ? null : finalImages;
  }

  static Future<File?> pickSingleImage({
    required ImageSource source,
    bool isCircle = false,
  }) async {
    final XFile? picked = await _picker.pickImage(
      source: source,
      imageQuality: 85,
    );

    if (picked == null) return null;

    return File(picked.path);
  }
}
