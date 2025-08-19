import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/symptoms_details/controller/symptoms_details_controller.dart';
import 'package:sipar_mobile/feature/symptoms_edit/view/symptoms_edit_page.dart';
import 'package:sipar_mobile/global_widgets/key_value_row.dart';
import 'package:sipar_mobile/global_widgets/sipar_button.dart';
import 'package:sipar_mobile/global_widgets/sipar_image_loader.dart';
import 'package:sipar_mobile/global_widgets/sipar_loading.dart';

class SymptomsDetailPage extends GetView<SymptomsDetailController> {
  const SymptomsDetailPage({super.key});

  static const route = '/symptoms-details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Gejala"),
      ),
      floatingActionButton: controller.isPakar
          ? Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Yakin untuk menghapus gejala ini?"),
                        actions: [
                          SiparButton(
                            key: const ValueKey("key_delete_symptoms"),
                            onTap: () async {
                              controller.deleteSymptoms();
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
                  key: const ValueKey("key_edit_symptoms_attempt"),
                  onPressed: () {
                    Get.toNamed(SymptomsEditPage.route,
                            arguments: controller.symptomsDetails.value)
                        ?.then((value) {
                      if (value == true) {
                        controller.showSuccessSnackbar(
                          title: "Gejala berhasil diperbaharui",
                        );
                        controller.getSymptomsDetails();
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
      body: Obx(() {
        if (controller.isLoading) {
          return const SiparLoading();
        }
        if (!controller.isError && controller.symptomsDetails.value != null) {
          final symptomsDetails = controller.symptomsDetails.value!;
          return RefreshIndicator.adaptive(
            onRefresh: () => controller.getSymptomsDetails(),
            child: ListView(
              children: [
                SiparImageLoader(
                    imageUrl: controller.symptomsDetails.value!.imageUrl),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(children: [
                    KeyValueRow(
                      leading: "Kode Gejala",
                      trailing: symptomsDetails.kode,
                    ),
                    KeyValueRow(
                      leading: "Gejala",
                      trailing: symptomsDetails.gejala,
                    ),
                    KeyValueRow(
                      leading: "Bobot",
                      trailing: symptomsDetails.bobot.toString(),
                    ),
                  ]),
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
