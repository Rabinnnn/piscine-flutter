import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../models/picked_image.dart';

class ImageService {
  static final ImagePicker _picker = ImagePicker();

  static Future<PickedImage?> pickFromCamera() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.camera);
    if (picked == null) return null;

    return PickedImage(
      file: File(picked.path),
      createdAt: DateTime.now(),
    );
  }

  static Future<PickedImage?> pickFromGallery() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return null;

    return PickedImage(
      file: File(picked.path),
      createdAt: DateTime.now(),
    );
  }
}
