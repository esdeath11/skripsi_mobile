import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sipar_mobile/global_widgets/sipar_button.dart';

class BaseController extends GetxController {
  final _isLoading = false.obs;

  void loadingState() {
    _isLoading.value = true;
  }

  void unloadingState() {
    _isLoading.value = false;
  }

  bool get isLoading => _isLoading.value;

  final _isError = false.obs;

  void errorState() {
    _isError.value = true;
  }

  void unerrorState() {
    _isError.value = false;
  }

  bool get isError => _isError.value;

  Future<XFile?> pickImage(ImageSource source) async {
    final imagePicker = ImagePicker();
    final image = await imagePicker.pickImage(source: source);

    if (image != null) {
      return image;
    }
    return null;
  }

  showSuccessSnackbar({required String title}) {
    Get.snackbar("SUKSES", title,
        backgroundColor: Colors.green, colorText: Colors.white);
  }

  showErrorSnackbar({required String title}) {
    Get.snackbar(
      "GAGAL",
      title,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }

  Future<File?> showImagePicker() async {
    File? selectedImage;

    await showModalBottomSheet(
        context: Get.context!,
        builder: (context) {
          return SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 20),
                const Text(
                  "Pilih Sumber Foto",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 20),
                InkWell(
                  onTap: () async {
                    await pickImage(ImageSource.camera).then((value) {
                      if (value != null) {
                        selectedImage = File(value.path);
                        Get.back();
                      }
                    });
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        Icon(
                          Icons.camera_alt_rounded,
                          size: 32,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Kamera",
                          style: TextStyle(
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () async {
                    await pickImage(ImageSource.gallery).then((value) {
                      if (value != null) {
                        selectedImage = File(value.path);
                        Get.back();
                      }
                    });
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        Icon(
                          Icons.photo_rounded,
                          size: 32,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Galeri",
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        });
    return selectedImage;
  }

  showErrorBottomSheet({required String message, required Function() onRetry}) {
    showModalBottomSheet(
      showDragHandle: true,
      scrollControlDisabledMaxHeightRatio: 1,
      context: Get.context!,
      builder: (context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        width: double.infinity,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/error.png",
                width: MediaQuery.sizeOf(context).width * 0.6,
                height: MediaQuery.sizeOf(context).width * 0.6,
              ),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: 16),
              SiparButton(
                onTap: () {
                  Get.back();
                  onRetry();
                },
                title: "Coba Lagi",
              ),
              const SizedBox(height: 10),
              SiparButton(
                onTap: () {
                  Get.until((route) => route.isFirst);
                },
                color: Colors.green[400]!,
                title: "Kembali ke Home",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
