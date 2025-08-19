import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/solution_details/controller/solution_details_controller.dart';
import 'package:sipar_mobile/feature/solution_edit/view/solution_edit_page.dart';
import 'package:sipar_mobile/global_widgets/key_value_row.dart';
import 'package:sipar_mobile/global_widgets/sipar_button.dart';
import 'package:sipar_mobile/global_widgets/sipar_image_loader.dart';
import 'package:sipar_mobile/global_widgets/sipar_loading.dart';

class SolutionDetailsPage extends GetView<SolutionDetailsController> {
  const SolutionDetailsPage({super.key});

  static const route = '/solution-details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Solusi"),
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
                        title:
                            const Text("Yakin untuk menghapus penyakit ini?"),
                        actions: [
                          SiparButton(
                            key: const ValueKey("key_delete_solution"),
                            onTap: () async {
                              controller.deleteSolution();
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
                  key: const ValueKey("key_edit_solution_attempt"),
                  onPressed: () {
                    Get.toNamed(
                      SolutionEditPage.route,
                      arguments: {
                        "solutionDetails": controller.solutionDetails.value,
                        "isEdit": true,
                      },
                    )?.then((value) {
                      if (value == true) {
                        controller.showSuccessSnackbar(
                          title: "Solusi berhasil diperbaharui",
                        );
                        controller.getSolutionDetails();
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
        if (!controller.isError && controller.solutionDetails.value != null) {
          final solutonDetails = controller.solutionDetails.value!;
          return RefreshIndicator.adaptive(
            onRefresh: () => controller.getSolutionDetails(),
            child: ListView(
              children: [
                SiparImageLoader(imageUrl: solutonDetails.imageUrl),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(children: [
                    KeyValueRow(
                        leading: "Kode Solusi",
                        trailing: solutonDetails.kodeSolusi),
                    KeyValueRow(
                      leading: "Nama Penyakit",
                      trailing: controller.diseaseName.value,
                    ),
                    KeyValueRow(
                      leading: "Nama Gejala",
                      trailing: controller.gejalaName.join(', '),
                    ),
                    KeyValueRow(
                      leading: "Bobot Penyakit",
                      trailing: solutonDetails.bobotPenyakit,
                    ),
                    KeyValueRow(
                        leading: "Bobot Total",
                        trailing: solutonDetails.bobotTotal.toString()),
                    const SizedBox(height: 4),
                    ...List.generate(solutonDetails.solusi.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 32,
                              child: Text(
                                "${(index + 1).toString()}. ",
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                solutonDetails.solusi[index],
                                style: const TextStyle(
                                  fontSize: 16,
                                ),
                                textAlign: TextAlign.start,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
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
