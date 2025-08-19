import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/solution_details/view/solution_details_page.dart';
import 'package:sipar_mobile/feature/solution_list/controller/solution_list_controller.dart';
import 'package:sipar_mobile/global_widgets/sipar_grid.dart';
import 'package:sipar_mobile/global_widgets/sipar_loading.dart';

class SolutionListPage extends GetView<SolutionListController> {
  const SolutionListPage({super.key});

  static const route = '/solution-list';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Solusi"),
      ),
      body: Obx(
        () {
          if (controller.isLoading) {
            return const SiparLoading();
          }
          if (!controller.isError) {
            return SafeArea(
              child: RefreshIndicator.adaptive(
                onRefresh: () => controller.getSolutionList(),
                child: ListView.separated(
                  itemCount: controller.solutionList.length,
                  padding: const EdgeInsets.all(16),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final element = controller.solutionList[index];
                    return SiparGrid(
                      key: ValueKey("key_solution_${element.kodeSolusi}"),
                      onTap: () =>
                          Get.toNamed(SolutionDetailsPage.route, arguments: {
                        "solutionId": element.kodeSolusi,
                        "userType": controller.userType,
                      })?.then((value) {
                        if (value == true) {
                          controller.showSuccessSnackbar(
                              title: "Solusi berhasil dihapus");
                        }
                      }),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Kode Solusi: ${element.kodeSolusi}",
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Nama Penyakit: ${controller.diseaseList.firstWhereOrNull((disease) => disease.kode == element.kodePenyakit)?.penyakit ?? ""}",
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          // const SizedBox(height: 4),
                          // Text(
                          //   "Bobot: ${element.bobotTotal}",
                          //   style: const TextStyle(
                          //     color: Colors.black,
                          //     fontWeight: FontWeight.w700,
                          //   ),
                          // ),
                          // const SizedBox(height: 4),
                          // Expanded(
                          //   child:
                          // Text(
                          //   element.solusi[0],
                          //   style: const TextStyle(
                          //       color: Colors.black,
                          //       fontWeight: FontWeight.w400,
                          //       fontSize: 12),
                          //   maxLines: 3,
                          //   overflow: TextOverflow.ellipsis,
                          // ),
                          // ),
                          // const SizedBox(height: 4),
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
