import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';
import 'package:sipar_mobile/data/models/symptoms.dart';
import 'package:sipar_mobile/data/repository/case_input_repository.dart';
import 'package:sipar_mobile/data/repository/symptoms_repository.dart';

class CaseInputController extends BaseController {
  final SymptomsRepository symptomsRepository;
  final CaseInputRepository caseInputRepository;
  CaseInputController(
    this.symptomsRepository,
    this.caseInputRepository,
  );

  final RxList<Symptoms> _symptomsList = <Symptoms>[].obs;
  RxList<Symptoms> selectedSymptomsIdList = <Symptoms>[].obs;
  final RxString searchString = "".obs;
  @override
  void onInit() {
    getSymptomsList();
    super.onInit();
  }

  List<Symptoms> get symptomsList => _symptomsList
      .where((p0) =>
          p0.gejala.toLowerCase().contains(searchString.value.toLowerCase()))
      .toList();

  selectSymptoms(Symptoms symptoms) {
    final idx = selectedSymptomsIdList
        .indexWhere((element) => element.kode == symptoms.kode);
    if (idx < 0) {
      if (selectedSymptomsIdList.length <= 6) {
        selectedSymptomsIdList.add(symptoms);
        selectedSymptomsIdList.refresh();
      } else {
        Fluttertoast.showToast(
            msg: "Pilih maksimal 7 gejala untuk mencari solusi",
            backgroundColor: Colors.red);
      }
    } else {
      selectedSymptomsIdList.removeAt(idx);
      selectedSymptomsIdList.refresh();
    }
  }

  Future<void> getSymptomsList() async {
    loadingState();
    // await Future.delayed(const Duration(milliseconds: 500));
    final result = await symptomsRepository.getSymptomsList();
    result.fold(
      (failure) {
        errorState();
        showErrorBottomSheet(
          message: failure.message,
          onRetry: getSymptomsList,
        );
      },
      (r) {
        unerrorState();
        _symptomsList.value = r;
      },
    );
    unloadingState();
  }
}
