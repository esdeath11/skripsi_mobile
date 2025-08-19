import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/image_viewer/view/image_viewer_page.dart';

class SiparImageLoader extends StatelessWidget {
  const SiparImageLoader({
    super.key,
    required this.imageUrl,
  });

  final String? imageUrl;
  @override
  Widget build(BuildContext context) {
    final phoneWidth = MediaQuery.sizeOf(context).width;
    if (imageUrl == null) {
      return SizedBox(
        height: phoneWidth,
        width: phoneWidth,
        child: const BaseImagePlaceholder(
            icon: Icons.photo, text: "Tidak ada foto."),
      );
    }
    return CachedNetworkImage(
      cacheKey: "${DateTime.now().toString()}-${imageUrl ?? ''}",
      imageUrl: imageUrl!,
      width: phoneWidth,
      height: phoneWidth,
      imageBuilder: (context, imageProvider) {
        return InkWell(
          onTap: () =>
              Get.toNamed(ImageViewerPage.route, arguments: imageProvider),
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: imageProvider,
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      },
      placeholder: (_, __) =>
          const Center(child: CircularProgressIndicator.adaptive()),
      errorWidget: (context, url, error) => const BaseImagePlaceholder(
          icon: Icons.error, text: "Gambar gagal untuk ditampilkan."),
    );
  }
}

class BaseImagePlaceholder extends StatelessWidget {
  const BaseImagePlaceholder({
    super.key,
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 80,
              color: Colors.white,
            ),
            const SizedBox(
              height: 12,
            ),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}
