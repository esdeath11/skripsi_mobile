import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/case_input/controller/case_input_controller.dart';
import 'package:sipar_mobile/feature/case_input_result/view/case_input_result_page.dart';
import 'package:sipar_mobile/global_widgets/sipar_button.dart';
import 'package:sipar_mobile/global_widgets/sipar_loading.dart';

class CaseInputPage extends GetView<CaseInputController> {
  const CaseInputPage({super.key});

  static const route = "/case-input";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cari Solusi "),
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const SiparLoading();
        }
        if (!controller.isError) {
          return SafeArea(
            child: Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.only(left: 16, right: 16, bottom: 16),
                  child: TextField(
                    onChanged: (value) {
                      controller.searchString.value = value;
                    },
                    onSubmitted: (value) => FocusScope.of(context).unfocus(),
                    decoration: InputDecoration(
                      suffixIcon: const Icon(Icons.search_rounded),
                      hintText: "Cari gejala berdasarkan nama...",
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(width: 2),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final symptoms = controller.symptomsList[index];
                      return Obx(
                        () => InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () => controller.selectSymptoms(symptoms),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: controller.selectedSymptomsIdList
                                          .firstWhereOrNull((element) =>
                                              element.kode == symptoms.kode) !=
                                      null
                                  ? Colors.blue[800]
                                  : Colors.blue[300],
                            ),
                            child: Row(
                              children: [
                                Text(
                                  symptoms.kode,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Text(
                                    controller.symptomsList[index].gejala,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    itemCount: controller.symptomsList.length,
                  ),
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: SiparButton(
                        key: const ValueKey("key_search_result"),
                        onTap: () {
                          if (controller.selectedSymptomsIdList.length >= 3) {
                            Get.toNamed(CaseInputResultPage.route,
                                arguments: controller.selectedSymptomsIdList);
                          } else {
                            Fluttertoast.showToast(
                              msg:
                                  "Pilih minimal 3 gejala untuk mencari solusi",
                              backgroundColor: Colors.red,
                            );
                          }
                        },
                        color: controller.selectedSymptomsIdList.length >= 3
                            ? Colors.green[400]
                            : Colors.grey,
                        title: "Cari Solusi",
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }
        return const SizedBox();
      }),
    );
  }
}
