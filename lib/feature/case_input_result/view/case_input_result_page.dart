import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/case_input_result/controller/case_input__result_controller.dart';
import 'package:sipar_mobile/feature/home/controller/home_controller.dart';
import 'package:sipar_mobile/feature/solution_details/view/solution_details_page.dart';
import 'package:sipar_mobile/global_widgets/sipar_grid.dart';
import 'package:sipar_mobile/global_widgets/sipar_loading.dart';

class CaseInputResultPage extends GetView<CaseInputResultController> {
  const CaseInputResultPage({super.key});

  static const route = "/case-input-result";

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hasil Pencarian"),
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const SiparLoading();
        }
        if (!controller.isError) {
          return SafeArea(
            child: controller.isLoading
                ? const SiparLoading()
                : controller.calculationResultList.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/images/empty-box-open.png",
                              width: MediaQuery.sizeOf(context).width * 0.3,
                              height: MediaQuery.sizeOf(context).width * 0.3,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              "Belum ada hasil.",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 24,
                              ),
                            ),
                            const SizedBox(height: 40),
                          ],
                        ),
                      )
                    : ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          const Text(
                            "Hasil pencarian solusi untuk gejala dengan kode: ",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ...List.generate(
                            !controller.showAll.value
                                ? min(3, controller.symptomsIdList.length)
                                : controller.symptomsIdList.length,
                            (index) => Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.blue[800]),
                              child: Row(
                                children: [
                                  Text(
                                    controller.symptomsIdList[index].kode,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Text(
                                      controller.symptomsIdList[index].gejala,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          if (controller.symptomsIdList.length > 3)
                            Align(
                              alignment: Alignment.center,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: () {
                                  controller.showAll.value =
                                      !controller.showAll.value;
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 2),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        controller.showAll.value
                                            ? "Lihat lebih sedikit"
                                            : "Lihat semua (+${controller.symptomsIdList.length - 3})",
                                        style:
                                            TextStyle(color: Colors.blue[800]!),
                                      ),
                                      Icon(
                                        controller.showAll.value
                                            ? Icons.arrow_drop_up_rounded
                                            : Icons.arrow_drop_down_rounded,
                                        color: Colors.blue[800]!,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          const SizedBox(height: 16),
                          const Text(
                            "Hasil Pencarian",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) => Row(
                              children: [
                                Expanded(
                                  child: SiparGrid(
                                    child: Text(
                                      "${controller.diseaseList.firstWhereOrNull((element) => element.kode.replaceFirst(RegExp(r'\bP'), "S") == controller.calculationResultList[index].kodeSolusi)?.penyakit ?? ""} - ${controller.calculationResultList[index].score}%",
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    onTap: () => Get.toNamed(
                                        SolutionDetailsPage.route,
                                        arguments: {
                                          "solutionId": controller
                                              .calculationResultList[index]
                                              .kodeSolusi,
                                          "userType": UserType.petani,
                                        }),
                                  ),
                                ),
                                if (homeController.currentUser ==
                                    UserType.pakar) ...[
                                  const SizedBox(width: 8),
                                  GestureDetector(
                                    key: const ValueKey(
                                        "key_add_solution_attempt"),
                                    onTap: () => controller.navigateToRevise(
                                        controller.calculationResultList[index]
                                            .kodeSolusi),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey[300],
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      padding: const EdgeInsets.all(16),
                                      child: Icon(
                                        Icons.add_rounded,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ),
                                ]
                              ],
                            ),
                            separatorBuilder: (context, index) =>
                                const SizedBox(
                              height: 12,
                            ),
                            itemCount: controller.calculationResultList.length,
                          ),
                          const SizedBox(height: 80),
                        ],
                      ),
          );
        }
        return const SizedBox();
      }),
    );
  }
}
