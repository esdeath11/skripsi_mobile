import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/symptoms_edit/controller/symptoms_edit_controller.dart';
import 'package:sipar_mobile/global_widgets/sipar_image_loader.dart';
import 'package:sipar_mobile/global_widgets/sipar_text_field.dart';

class SymptomsEditPage extends GetView<SymptomsEditController> {
  const SymptomsEditPage({super.key});

  static const route = '/symptoms-edit';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          controller.symptomsDetails != null ? "Edit Gejala" : "Tambah Gejala",
        ),
      ),
      floatingActionButton: FloatingActionButton(
        key: ValueKey(
          controller.symptomsDetails != null
              ? "key_edit_symptoms"
              : "key_add_symptoms",
        ),
        onPressed: () {
          controller.submit();
        },
        child: const Icon(
          Icons.save_rounded,
        ),
      ),
      body: Obx(
        () => ListView(
          children: [
            Stack(
              children: [
                controller.selectedImage == null
                    ? SiparImageLoader(
                        imageUrl: controller.symptomsDetails?.imageUrl,
                      )
                    : Image.file(
                        controller.selectedImage!,
                        width: Get.width,
                        height: Get.width,
                        fit: BoxFit.cover,
                      ),
                InkWell(
                  onTap: () async {
                    final image = await controller.showImagePicker();
                    if (image != null) {
                      controller.setSelectedImage(image);
                    }
                  },
                  child: Container(
                    width: Get.width,
                    height: Get.width,
                    color: Colors.black.withOpacity(0.5),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.edit,
                          size: 40,
                          color: Colors.white,
                        ),
                        SizedBox(height: 12),
                        Text(
                          "Ganti Gambar",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            FormBuilder(
              initialValue: controller.initialData ?? {},
              key: controller.formKey,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  children: [
                    if (controller.symptomsDetails != null)
                      SiparTextField(
                        title: "Kode Gejala",
                        name: "symptoms_code",
                        enabled: controller.symptomsDetails == null,
                      ),
                    const SizedBox(height: 12),
                    const SiparTextField(
                      title: "Gejala",
                      name: "symptoms",
                    ),
                    const SizedBox(height: 12),
                    const SiparTextField(
                      title: "Bobot",
                      name: "weight",
                      type: TextInputType.number,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
