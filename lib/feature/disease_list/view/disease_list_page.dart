import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/disease_details/view/disease_details_page.dart';
import 'package:sipar_mobile/feature/disease_edit/view/disease_edit_page.dart';
import 'package:sipar_mobile/feature/disease_list/controller/disease_list_controller.dart';
import 'package:sipar_mobile/global_widgets/sipar_grid.dart';
import 'package:sipar_mobile/global_widgets/sipar_loading.dart';

class DiseaseListPage extends GetView<DiseaseListController> {
  const DiseaseListPage({super.key});

  static const route = '/disease-list';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Penyakit"),
      ),
      floatingActionButton: controller.isPakar
          ? FloatingActionButton(
              key: const ValueKey("key_add_disease_attempt"),
              onPressed: () {
                Get.toNamed(DiseaseEditPage.route)?.then((value) {
                  if (value == true) {
                    controller.showSuccessSnackbar(
                        title: "Penyakit berhasil ditambahkan");
                    controller.getDiseaseList();
                  }
                });
              },
              child: const Icon(
                Icons.add_rounded,
              ),
            )
          : null,
      body: Obx(
        () {
          if (controller.isLoading) {
            return const SiparLoading();
          }
          if (!controller.isError) {
            return SafeArea(
              child: RefreshIndicator.adaptive(
                onRefresh: () => controller.getDiseaseList(),
                child: ListView.separated(
                  itemCount: controller.diseaseList.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  padding: const EdgeInsets.all(16),
                  itemBuilder: (context, index) {
                    final element = controller.diseaseList[index];
                    return SiparGrid(
                      key: ValueKey("key_disease_${element.kode}"),
                      onTap: () {
                        Get.toNamed(
                          DiseaseDetailsPage.route,
                          arguments: {
                            'diseaseId': element.kode,
                            'userType': controller.userType,
                          },
                        )?.then((value) {
                          if (value == true) {
                            controller.getDiseaseList();
                            controller.showSuccessSnackbar(
                                title: "Penyakit berhasil dihapus");
                          }
                        });
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Kode Penyakit: ${element.kode}",
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Penyakit: ${element.penyakit}",
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            );
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}
