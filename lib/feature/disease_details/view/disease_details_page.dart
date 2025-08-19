import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/disease_details/controller/disease_details_controller.dart';
import 'package:sipar_mobile/feature/disease_edit/view/disease_edit_page.dart';
import 'package:sipar_mobile/global_widgets/key_value_row.dart';
import 'package:sipar_mobile/global_widgets/sipar_button.dart';
import 'package:sipar_mobile/global_widgets/sipar_image_loader.dart';
import 'package:sipar_mobile/global_widgets/sipar_loading.dart';

class DiseaseDetailsPage extends GetView<DiseaseDetailsController> {
  const DiseaseDetailsPage({super.key});

  static const route = '/disease-details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: controller.isPakar
          ? Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title:
                            const Text("Yakin untuk menghapus penyakit ini?"),
                        actions: [
                          SiparButton(
                            key: const ValueKey("key_delete_disease"),
                            onTap: () async {
                              controller.deleteDisease();
                              Get.back();
                            },
                            title: "Ya",
                            color: Colors.red,
                          ),
                          const SizedBox(height: 12),
                          SiparButton(
                            onTap: () {
                              Get.back();
                            },
                            title: "Tidak",
                            color: Colors.grey[400],
                          ),
                        ],
                      ),
                    );
                  },
                  backgroundColor: Colors.red,
                  child: const Icon(Icons.delete_rounded),
                ),
                const SizedBox(height: 16),
                FloatingActionButton(
                  key: const ValueKey("key_edit_disease_attempt"),
                  onPressed: () {
                    Get.toNamed(DiseaseEditPage.route,
                            arguments: controller.diseaseDetails.value)
                        ?.then((value) {
                      if (value == true) {
                        controller.showSuccessSnackbar(
                          title: "Penyakit berhasil diperbaharui",
                        );
                        controller.getDiseaseDetails();
                      }
                    });
                  },
                  child: const Icon(
                    Icons.edit_rounded,
                  ),
                ),
              ],
            )
          : null,
      appBar: AppBar(
        title: const Text("Detail Penyakit"),
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const SiparLoading();
        }
        if (!controller.isError && controller.diseaseDetails.value != null) {
          final diseaseDetails = controller.diseaseDetails.value!;
          return RefreshIndicator.adaptive(
            onRefresh: () => controller.getDiseaseDetails(),
            child: ListView(
              children: [
                SiparImageLoader(imageUrl: diseaseDetails.imageUrl),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      KeyValueRow(
                        leading: "Kode Penyakit",
                        trailing: diseaseDetails.kode,
                      ),
                      KeyValueRow(
                        leading: "Penyakit",
                        trailing: diseaseDetails.penyakit ?? '',
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        }
        return const SizedBox();
      }),
    );
  }
}
