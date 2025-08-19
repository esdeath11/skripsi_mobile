import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/solution_edit/controller/solution_edit_controller.dart';
import 'package:sipar_mobile/feature/solution_edit/solution_input/view/solution_input_page.dart';
import 'package:sipar_mobile/feature/solution_edit/symptoms_input/view/symptoms_input_page.dart';
import 'package:sipar_mobile/global_widgets/sipar_text_field.dart';

class SolutionEditPage extends GetView<SolutionEditController> {
  const SolutionEditPage({super.key});

  static const route = '/solution-edit';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Edit Solusi",
        ),
      ),
      floatingActionButton: FloatingActionButton(
        key: ValueKey(
            controller.isEdit ? "key_edit_solution" : "key_add_solution"),
        onPressed: () {
          controller.submit();
        },
        child: const Icon(
          Icons.save_rounded,
        ),
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator.adaptive());
        }
        if (!controller.isError) {
          return ListView(
            children: [
              FormBuilder(
                initialValue: controller.initialData ?? {},
                key: controller.formKey,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (controller.solutionDetails != null)
                        const SiparTextField(
                          title: "Kode Solusi",
                          name: "solution_code",
                          enabled: false,
                        ),
                      const SizedBox(height: 12),
                      _getDropdown(
                        title: "Penyakit",
                        items: List.generate(
                          controller.diseaseList.length,
                          (index) => DropdownMenuItem(
                            value: controller.diseaseList[index].kode,
                            child: Text(
                              "${controller.diseaseList[index].penyakit} - ${controller.diseaseList[index].kode}",
                            ),
                          ),
                        ),
                        name: "disease",
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Solusi",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(
                                SolutionInputPage.route,
                                arguments: controller.solutionList,
                              );
                            },
                            child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: Colors.blue,
                                ),
                                child: const Row(
                                  children: [
                                    Text(
                                      "Edit",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Icon(
                                      Icons.edit_rounded,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ],
                                )),
                          ),
                        ],
                      ),
                      ...List.generate(
                        controller.solutionList.length,
                        (index) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          margin: const EdgeInsets.only(top: 12),
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              width: 1.5,
                              color: Colors.grey,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 12,
                                backgroundColor: Colors.black,
                                child: Text(
                                  (index + 1).toString(),
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  controller.solutionList[index],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ).toList(),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Gejala",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(
                                SymptomsInputPage.route,
                                arguments: {
                                  'symptomsList': controller.symptomsList,
                                  'solutionSymptomsList':
                                      controller.solutionSymptomsList,
                                },
                              );
                            },
                            child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: Colors.blue,
                                ),
                                child: const Row(
                                  children: [
                                    Text(
                                      "Edit",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Icon(
                                      Icons.edit_rounded,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ],
                                )),
                          ),
                        ],
                      ),
                      ...List.generate(
                        controller.solutionSymptomsList.length,
                        (index) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          margin: const EdgeInsets.only(top: 12),
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              width: 1.5,
                              color: Colors.grey,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 12,
                                backgroundColor: Colors.black,
                                child: Text(
                                  (index + 1).toString(),
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  "${controller.symptomsList.firstWhereOrNull((element) => element.kode == controller.solutionSymptomsList[index].kode)?.kode} - ${controller.solutionSymptomsList[index].gejala}",
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(controller.solutionSymptomsList[index].bobot
                                  .toString()),
                            ],
                          ),
                        ),
                      ).toList(),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
            ],
          );
        }
        return const SizedBox();
      }),
    );
  }
}

Widget _getDropdown({
  required String title,
  required List<DropdownMenuItem> items,
  required String name,
}) {
  return FormBuilderDropdown(
    name: name,
    enabled: false,
    decoration: InputDecoration(
      label: Text(title),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          12,
        ),
        borderSide: const BorderSide(
          color: Colors.grey,
          width: 1.5,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          width: 2,
          color: Colors.blue,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          12,
        ),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 1.5,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          12,
        ),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 2,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          12,
        ),
        borderSide: const BorderSide(
          color: Colors.grey,
          width: 1.5,
        ),
      ),
    ),
    items: items,
  );
}
