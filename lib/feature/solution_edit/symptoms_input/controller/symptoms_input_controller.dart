import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';
import 'package:sipar_mobile/data/models/symptoms.dart';
import 'package:sipar_mobile/data/repository/symptoms_repository.dart';
import 'package:sipar_mobile/global_widgets/sipar_button.dart';
import 'package:sipar_mobile/global_widgets/sipar_text_field.dart';
import 'package:uuid/uuid.dart';

class SymptomsInputController extends BaseController {
  final SymptomsRepository symptomsRepository;

  SymptomsInputController(this.symptomsRepository);

  List<Symptoms> symptomsList = [];
  List<Symptoms> solutionSymptomsList = [];
  ScrollController scrollController = ScrollController();
  RxBool isOnSelects = false.obs;

  @override
  void onInit() {
    symptomsList = Get.arguments['symptomsList'];
    solutionSymptomsList = Get.arguments['solutionSymptomsList'];
    super.onInit();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  showTextDialog() {
    Rx<bool> newMode = false.obs;
    Rxn<Symptoms> newSymptoms = Rxn();

    final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();
    showDialog(
      context: Get.context!,
      builder: (context) => AlertDialog(
        actions: [
          SiparButton(
            onTap: () async {
              if (newMode.isFalse) {
                if (newSymptoms.value == null) {
                  showErrorSnackbar(title: "Tidak boleh kosong");
                  return;
                }

                final isContain = solutionSymptomsList.firstWhereOrNull(
                    (element) => element.gejala == newSymptoms.value?.gejala);

                if (isContain != null) {
                  showErrorSnackbar(title: "Terdapat duplikasi gejala");
                  return;
                }

                solutionSymptomsList.add(newSymptoms.value!);

                scrollController.animateTo(
                  scrollController.position.maxScrollExtent,
                  duration: const Duration(seconds: 1),
                  curve: Curves.fastOutSlowIn,
                );
                Get.back();
                await Future.delayed(const Duration(milliseconds: 1000));
                scrollController.animateTo(
                  scrollController.position.maxScrollExtent,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                );
              } else {
                if (formKey.currentState?.saveAndValidate() ?? false) {
                  String newSymptomsName =
                      formKey.currentState!.value['symptoms'];
                  int? newSymptomsWeight =
                      int.tryParse(formKey.currentState!.value['weight']);
                  if (newSymptomsWeight == null) {
                    showErrorSnackbar(title: "Bobot tidak angka.");
                    return;
                  }

                  final result = await symptomsRepository.addSymptoms(
                      weight: newSymptomsWeight, symptoms: newSymptomsName);

                  result.fold(
                      (l) => showErrorSnackbar(
                          title: "Penambahan gejala baru gagal."), (r) async {
                    final sys = Symptoms(
                      id: const Uuid().v4(),
                      kode: r.kode,
                      gejala: r.gejala,
                      bobot: newSymptomsWeight,
                      imageUrl: null,
                    );
                    symptomsList.add(sys);
                    solutionSymptomsList.add(sys);
                    Get.back();
                  });
                }
              }
            },
            title: "Simpan",
          ),
          Obx(() {
            if (newMode.isFalse) {
              return Container(
                padding: const EdgeInsets.only(top: 8),
                width: double.infinity,
                child: TextButton(
                  onPressed: () {
                    newMode.value = true;
                  },
                  child: const Text("Tambahkan Gejala Baru"),
                ),
              );
            }
            return const SizedBox();
          }),
        ],
        content: Obx(
          () => newMode.isFalse
              ? Row(
                  children: [
                    Expanded(
                      child: FormBuilderDropdown(
                        onChanged: (value) {
                          if (value != null) {
                            newSymptoms.value = symptomsList
                                .firstWhere((element) => element.kode == value);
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
                        name: "new_symptoms",
                        items: List.generate(
                          symptomsList.length,
                          (index) => DropdownMenuItem(
                            value: symptomsList[index].kode,
                            child: Text(
                              "${symptomsList[index].kode} - ${symptomsList[index].gejala}",
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Obx(
                      () {
                        if (newSymptoms.value != null) {
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text("Bobot"),
                              const SizedBox(height: 2),
                              Text(
                                newSymptoms.value?.bobot.toString() ?? '',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          );
                        }
                        return const SizedBox();
                      },
                    )
                  ],
                )
              : FormBuilder(
                  key: formKey,
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SiparTextField(
                        title: "Gejala",
                        name: "symptoms",
                      ),
                      SizedBox(height: 12),
                      SiparTextField(
                        title: "Bobot",
                        name: "weight",
                        type: TextInputType.number,
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
