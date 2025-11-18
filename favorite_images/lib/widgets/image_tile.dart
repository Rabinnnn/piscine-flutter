import 'package:flutter/material.dart';
import '../models/picked_image.dart';

class ImageTile extends StatelessWidget {
  final PickedImage image;
  final VoidCallback onTap;

  const ImageTile({required this.image, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Image.file(
        image.file,
        fit: BoxFit.cover,
      ),
    );
  }
}
