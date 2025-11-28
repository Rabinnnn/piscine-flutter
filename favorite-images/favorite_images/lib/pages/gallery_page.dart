import 'package:flutter/material.dart';
import '../models/picked_image.dart';
import '../services/image_service.dart';
import '../widgets/image_tile.dart';
import 'full_image_page.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  final List<PickedImage> _images = [];

  Future<void> _pick(ImageSourceOption option) async {
    PickedImage? newImg;

    if (option == ImageSourceOption.camera) {
      newImg = await ImageService.pickFromCamera();
    } else {
      newImg = await ImageService.pickFromGallery();
    }

    if (newImg != null) {
      setState(() {
        _images.add(newImg!);
      });
    }
  }

  void _showPickerOptions() {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Open Camera"),
              onTap: () {
                Navigator.pop(context);
                _pick(ImageSourceOption.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Open Gallery"),
              onTap: () {
                Navigator.pop(context);
                _pick(ImageSourceOption.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Gallery"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_a_photo),
            onPressed: _showPickerOptions,
          ),
        ],
      ),
      body: _images.isEmpty
          ? const Center(
              child: Text(
                "No images selected",
                style: TextStyle(fontSize: 18),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: _images.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemBuilder: (_, index) {
                return ImageTile(
                  image: _images[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            FullImagePage(image: _images[index]),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}

enum ImageSourceOption { camera, gallery }
