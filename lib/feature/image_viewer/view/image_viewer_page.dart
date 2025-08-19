import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';

class ImageViewerPage extends StatelessWidget {
  const ImageViewerPage({super.key});

  static const route = '/image-viewer';

  @override
  Widget build(BuildContext context) {
    final ImageProvider imageProvider = Get.arguments as ImageProvider;
    return Scaffold(
      appBar: AppBar(),
      body: PhotoView(
        imageProvider: imageProvider,
        backgroundDecoration: const BoxDecoration(color: Colors.white),
      ),
    );
  }
}
