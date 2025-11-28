import 'package:flutter/material.dart';
import '../models/picked_image.dart';

class FullImagePage extends StatelessWidget {
  final PickedImage image;

  const FullImagePage({required this.image, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: InteractiveViewer(
          minScale: 0.5,
          maxScale: 4,
          child: Image.file(image.file),
        ),
      ),
    );
  }
}
