import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';
import 'package:sipar_mobile/data/models/disease.dart';
import 'package:sipar_mobile/data/models/solution_details.dart';
import 'package:sipar_mobile/data/models/symptoms.dart';
import 'package:sipar_mobile/data/repository/disease_repository.dart';
// import 'package:sipar_mobile/data/models/solution_details.dart';
import 'package:sipar_mobile/data/repository/solution_repository.dart';
import 'package:sipar_mobile/data/repository/symptoms_repository.dart';
// import 'package:sipar_mobile/feature/home/controller/home_controller.dart';

// class SolutionEditParams {
//   final UserType type;
//   final SolutionDetails solutionDetails;

//   SolutionEditParams({
//     required this.type,
//     required this.solutionDetails,
//   });
// }

class SolutionEditController extends BaseController {
  final SolutionRepository solutionRepository;
  final DiseaseRepository diseaseRepository;
  final SymptomsRepository symptomsRepository;
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();
  SolutionEditController(
    this.solutionRepository,
    this.diseaseRepository,
    this.symptomsRepository,
  );

  final Rxn<File> _selectedImage = Rxn();
  late final bool isEdit;

  setSelectedImage(File file) {
    _selectedImage.value = file;
  }

  File? get selectedImage => _selectedImage.value;

  Future<void> submit() async {
    if (formKey.currentState?.saveAndValidate() ?? false) {
      final penyakit = formKey.currentState!.value['disease'];
      if (solutionList.isEmpty) {
        showErrorSnackbar(title: "Solusi tidak boleh kosong");
      }
      if (solutionSymptomsList.isEmpty) {
        showErrorSnackbar(title: "Gejala tidak boleh kosong");
      }

      final weigthTotal = solutionSymptomsList.fold(
        0,
        (previousValue, element) => previousValue + element.bobot!,
      );
      loadingState();
      final res = isEdit
          ? await solutionRepository.submitEditSolution(
              diseaseId: penyakit,
              symptoms:
                  solutionSymptomsList.map((element) => element.kode).toList(),
              weights: solutionSymptomsList
                  .map((element) => element.bobot?.toString() ?? '')
                  .toList(),
              weightTotal: weigthTotal,
              solutions: solutionList,
              solutionId: solutionDetails?.kodeSolusi ?? '',
            )
          : await solutionRepository.submitAddSolution(
              diseaseId: penyakit,
              symptoms:
                  solutionSymptomsList.map((element) => element.kode).toList(),
              weights: solutionSymptomsList
                  .map((element) => element.bobot?.toString() ?? '')
                  .toList(),
              weightTotal: weigthTotal,
              solutions: solutionList,
            );
      res.fold((l) => showErrorBottomSheet(message: l.message, onRetry: submit),
          (r) {
        Get.back(result: true);
      });
    }
  }

  late final SolutionDetails? solutionDetails;
  late final Map<String, dynamic>? initialData;

  RxList<Disease> diseaseList = <Disease>[].obs;
  RxList<Symptoms> symptomsList = <Symptoms>[].obs;

  final RxList<String> solutionList = <String>[].obs;
  final RxList<Symptoms> solutionSymptomsList = <Symptoms>[].obs;
  RxInt additionalSolution = 0.obs;

  Future<void> loadData() async {
    if (isError) {
      unerrorState();
    }
    loadingState();

    final diseaseRes = await diseaseRepository.getDiseaseList();

    diseaseRes.fold(
      (l) {
        errorState();
        showErrorBottomSheet(message: l.message, onRetry: loadData);
      },
      (r) => diseaseList.value = r,
    );

    if (diseaseRes.isLeft()) return;

    final symptomsRes = await symptomsRepository.getSymptomsList();
    symptomsRes.fold(
      (l) {
        errorState();
        showErrorBottomSheet(message: l.message, onRetry: loadData);
      },
      (r) {
        symptomsList.value = r;

        final selectedSolutions = List.from(
            solutionDetails?.kodeGejala.split(RegExp(r',\s*')) ?? <String>[]);

        for (var code in selectedSolutions) {
          final sys = symptomsList
              .firstWhereOrNull((symptoms) => code == symptoms.kode);
          if (sys != null) solutionSymptomsList.add(sys);
        }
      },
    );
    if (diseaseRes.isRight()) unloadingState();
  }

  @override
  void onInit() {
    solutionDetails = Get.arguments['solutionDetails'];
    isEdit = Get.arguments['isEdit'];
    solutionList.value = List.from(solutionDetails?.solusi ?? <String>[]);

    if (solutionDetails != null) {
      initialData = {
        "solution_code": solutionDetails!.kodeSolusi,
        "disease": solutionDetails!.kodePenyakit,
      };
    } else {
      initialData = null;
    }

    loadData();

    super.onInit();
  }

  bool hasDuplicates(List<String> list) {
    var seen = <String>{};
    for (var element in list) {
      if (seen.contains(element)) {
        return true;
      }
      seen.add(element);
    }
    return false;
  }
}
