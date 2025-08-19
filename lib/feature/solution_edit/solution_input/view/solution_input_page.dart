import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/solution_edit/solution_input/controller/solution_input_controller.dart';
import 'package:sipar_mobile/global_widgets/sipar_button.dart';

class SolutionInputPage extends GetView<SolutionInputController> {
  const SolutionInputPage({super.key});

  static const route = '/solution-input';
  @override
  Widget build(BuildContext context) {
    showTextDialog({
      required int? index,
    }) {
      String newSolution = '';
      if (index != null) {
        newSolution = controller.solutionList[index];
      }
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          actions: [
            SiparButton(
                onTap: () {
                  if (newSolution.isEmpty) {
                    controller.showErrorSnackbar(title: "Tidak boleh kosong");
                    return;
                  }
                  if (index == null) {
                    if (controller.solutionList.contains(newSolution)) {
                      controller.showErrorSnackbar(
                          title: "Terdapat duplikasi solusi");
                      return;
                    }
                    controller.solutionList.add(newSolution);
                    Get.back();
                  } else {
                    controller.solutionList[index] = newSolution;
                    Get.back();
                  }
                },
                title: "Simpan"),
          ],
          content: TextFormField(
            maxLines: null,
            initialValue: index != null ? controller.solutionList[index] : null,
            onChanged: (value) {
              newSolution = value;
            },
            decoration: InputDecoration(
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
          ),
        ),
      );
    }

    return Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(
                onPressed: () => showTextDialog(index: null),
                icon: const Icon(Icons.edit_rounded)),
          ],
        ),
        body: Obx(() => ReorderableListView(
              padding: const EdgeInsets.all(16),
              children: List.generate(
                controller.solutionList.length,
                (index) => Dismissible(
                  onDismissed: (_) {
                    controller.solutionList.removeAt(index);
                  },
                  direction: DismissDirection.endToStart,
                  key: ValueKey(controller.solutionList[index] +
                      DateTime.now().toIso8601String()),
                  background: Container(
                    alignment: Alignment.bottomCenter,
                    padding: const EdgeInsets.only(top: 12),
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
                  child: GestureDetector(
                    onTap: () => showTextDialog(index: index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      margin: const EdgeInsets.only(top: 12),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          width: 1,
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
                  ),
                ),
              ).toList(),
              onReorder: (oldIndex, newIndex) {
                if (newIndex > oldIndex) {
                  newIndex--;
                }
                final item = controller.solutionList.removeAt(oldIndex);

                controller.solutionList.insert(newIndex, item);
              },
            )));
  }
}
