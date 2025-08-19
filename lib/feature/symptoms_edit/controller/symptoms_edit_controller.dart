import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';
import 'package:sipar_mobile/data/models/symptoms_details.dart';
// import 'package:sipar_mobile/data/repository/disease_repository.dart';
import 'package:sipar_mobile/data/repository/symptoms_repository.dart';

class SymptomsEditController extends BaseController {
  final SymptomsRepository symptomsRepository;
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();
  SymptomsEditController(this.symptomsRepository);

  final Rxn<File> _selectedImage = Rxn();

  setSelectedImage(File file) {
    _selectedImage.value = file;
  }

  File? get selectedImage => _selectedImage.value;

  Future<void> submit() async {
    if (formKey.currentState?.saveAndValidate() ?? false) {
      final weight = int.parse(formKey.currentState!.value['weight']);
      final symptoms = formKey.currentState!.value['symptoms'];

      loadingState();
      if (symptomsDetails != null) {
        if (selectedImage != null) {
          final res = await symptomsRepository.editDiseaseImage(
            image: selectedImage!,
            kode: symptomsDetails!.kode,
          );
          if (res.isLeft()) {
            unloadingState();
            showErrorSnackbar(title: "Gejala gagal untuk diperbarui");
            return;
          }
        }

        final res = await symptomsRepository.editSymptoms(
          kode: symptomsDetails!.kode,
          bobot: weight,
          gejala: symptoms,
        );
        res.fold(
          (l) => showErrorSnackbar(title: "Gejala gagal untuk diperbarui"),
          (r) => Get.back(result: true),
        );
      } else {
        if (selectedImage == null) {
          unloadingState();
          showErrorSnackbar(title: "Gambar tidak boleh kosong");
          return;
        }

        final addDisease = await symptomsRepository.addSymptoms(
            weight: weight, symptoms: symptoms);

        addDisease.fold((l) {
          unloadingState();
          showErrorSnackbar(title: "Gejala gagal untuk ditambahkan");
        }, (r) async {
          final res = await symptomsRepository.addDiseaseImage(
            image: selectedImage!,
            kode: r.kode,
          );
          res.fold(
            (l) => showErrorSnackbar(title: "Gejala gagal untuk ditambahkan"),
            (r) => Get.back(result: true),
          );
        });
      }
    }
  }

  SymptomsDetails? symptomsDetails;
  late final Map<String, dynamic>? initialData;

  @override
  void onInit() {
    symptomsDetails = Get.arguments;
    if (symptomsDetails != null) {
      initialData = {
        "symptoms_code": symptomsDetails!.kode,
        "symptoms": symptomsDetails!.gejala,
        "weight": symptomsDetails!.bobot.toString(),
      };
    } else {
      initialData = null;
    }

    super.onInit();
  }
}
