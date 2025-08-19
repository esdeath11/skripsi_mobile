import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/symptoms_details/view/symptoms_details_page.dart';
import 'package:sipar_mobile/feature/symptoms_edit/view/symptoms_edit_page.dart';
import 'package:sipar_mobile/feature/symptoms_list/controller/symptoms_list_controller.dart';
import 'package:sipar_mobile/global_widgets/sipar_grid.dart';
import 'package:sipar_mobile/global_widgets/sipar_loading.dart';

class SymptomsListPage extends GetView<SymptomsListController> {
  const SymptomsListPage({super.key});

  static const route = '/symptoms-list';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Gejala"),
      ),
      floatingActionButton: controller.isPakar
          ? FloatingActionButton(
              key: const ValueKey("key_add_symptoms_attempt"),
              onPressed: () =>
                  Get.toNamed(SymptomsEditPage.route)?.then((value) {
                if (value == true) {
                  controller.showSuccessSnackbar(
                      title: "Gejala berhasil ditambahkan");
                  controller.getSymptomsList();
                }
              }),
              backgroundColor: Colors.green,
              child: const Icon(Icons.add_rounded),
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
                onRefresh: () => controller.getSymptomsList(),
                child: ListView.separated(
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemCount: controller.symptomsList.length,
                  padding: const EdgeInsets.all(16),
                  itemBuilder: (context, index) {
                    final element = controller.symptomsList[index];
                    return SiparGrid(
                      key: ValueKey("key_symptoms_${element.kode}"),
                      onTap: () => Get.toNamed(
                        SymptomsDetailPage.route,
                        arguments: {
                          'symptomsId': element.kode,
                          'userType': controller.userType,
                        },
                      )?.then((value) {
                        if (value == true) {
                          controller.getSymptomsList();
                          controller.showSuccessSnackbar(
                              title: "Penyakit berhasil dihapus");
                        }
                      }),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Kode Gejala: ${element.kode}",
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Gejala: ${element.gejala}",
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          // const SizedBox(height: 4),
                          // Text(
                          //   "Bobot: ${element.bobot}",
                          //   style: const TextStyle(
                          //     color: Colors.black,
                          //     fontWeight: FontWeight.w700,
                          //   ),
                          // ),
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
