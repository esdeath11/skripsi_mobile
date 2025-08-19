import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/solution_edit/symptoms_input/controller/symptoms_input_controller.dart';

class SymptomsInputPage extends GetView<SymptomsInputController> {
  const SymptomsInputPage({super.key});

  static const route = '/symptoms-input';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () => controller.showTextDialog(),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Obx(
        () => ListView(
          controller: controller.scrollController,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            ...List.generate(
              controller.solutionSymptomsList.length,
              (index) => Dismissible(
                onDismissed: (_) {
                  controller.solutionSymptomsList.removeAt(index);
                },
                direction: DismissDirection.endToStart,
                key: ValueKey(controller.solutionSymptomsList[index].id),
                background: Container(
                  padding: const EdgeInsets.only(bottom: 6, top: 6),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(
                      Icons.delete_rounded,
                      color: Colors.white,
                    ),
                  ),
                ),
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      width: 1,
                      color: Colors.grey,
                    ),
                    color: Colors.grey[200],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: FormBuilderDropdown(
                          onChanged: (value) {
                            if (value != null) {
                              final solution = controller.symptomsList
                                  .firstWhereOrNull(
                                      (element) => element.kode == value);
                              if (solution != null) {
                                controller.solutionSymptomsList[index] =
                                    solution;
                              }
                            }
                          },
                          decoration: InputDecoration(
                              filled: true,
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
                              )),
                          name: "symptoms_$index",
                          items: List.generate(
                            controller.symptomsList.length,
                            (index) => DropdownMenuItem(
                              value: controller.symptomsList[index].kode,
                              child: Text(
                                "${controller.symptomsList[index].kode} - ${controller.symptomsList[index].gejala}",
                              ),
                            ),
                          ),
                          initialValue:
                              controller.solutionSymptomsList[index].kode,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Column(
                          children: [
                            const Text("Bobot"),
                            const SizedBox(height: 2),
                            Text(
                              controller.solutionSymptomsList[index].bobot
                                      ?.toString() ??
                                  '',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );

    // body: Obx(() => ReorderableListView(
    //       padding: const EdgeInsets.all(16),
    //       children: List.generate(
    //         controller.solutionList.length,
    //         (index) => Dismissible(
    //           onDismissed: (_) {
    //             controller.solutionList.removeAt(index);
    //           },
    //           direction: DismissDirection.endToStart,
    //           key: ValueKey(controller.solutionList[index]),
    //           background: Container(
    //             alignment: Alignment.bottomCenter,
    //             padding: const EdgeInsets.only(top: 12),
    //             child: Container(
    //               decoration: BoxDecoration(
    //                 color: Colors.red,
    //                 borderRadius: BorderRadius.circular(12),
    //               ),
    //               alignment: Alignment.centerRight,
    //               padding: const EdgeInsets.only(right: 20),
    //               child: const Icon(
    //                 Icons.delete_rounded,
    //                 color: Colors.white,
    //               ),
    //             ),
    //           ),
    //           child: GestureDetector(
    //             onTap: () => showTextDialog(index: index),
    //             child: Container(
    //               padding: const EdgeInsets.symmetric(
    //                   horizontal: 12, vertical: 8),
    //               margin: const EdgeInsets.only(top: 12),
    //               alignment: Alignment.centerLeft,
    //               decoration: BoxDecoration(
    //                 borderRadius: BorderRadius.circular(12),
    //                 border: Border.all(
    //                   width: 1,
    //                   color: Colors.grey,
    //                 ),
    //               ),
    //               child: Row(
    //                 crossAxisAlignment: CrossAxisAlignment.start,
    //                 children: [
    //                   CircleAvatar(
    //                     radius: 12,
    //                     backgroundColor: Colors.black,
    //                     child: Text(
    //                       (index + 1).toString(),
    //                       style: const TextStyle(fontSize: 12),
    //                     ),
    //                   ),
    //                   const SizedBox(width: 12),
    //                   Expanded(
    //                     child: Text(
    //                       controller.solutionList[index],
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //             ),
    //           ),
    //         ),
    //       ).toList(),
    //       onReorder: (oldIndex, newIndex) {
    //         if (newIndex > oldIndex) {
    //           newIndex--;
    //         }
    //         final item = controller.solutionList.removeAt(oldIndex);

    //         controller.solutionList.insert(newIndex, item);
    //       },
    //     )));
  }
}
