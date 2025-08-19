import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';
import 'package:sipar_mobile/data/models/disease_details.dart';
import 'package:sipar_mobile/data/repository/disease_repository.dart';

class DiseaseEditController extends BaseController {
  final DiseaseRepository diseaseRepository;
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();
  DiseaseEditController(this.diseaseRepository);

  final Rxn<File> _selectedImage = Rxn();

  setSelectedImage(File file) {
    _selectedImage.value = file;
  }

  File? get selectedImage => _selectedImage.value;

  Future<void> submit() async {
    if (formKey.currentState?.saveAndValidate() ?? false) {
      final penyakit = formKey.currentState!.value['disease'];
      loadingState();
      if (diseaseDetails != null) {
        if (selectedImage != null) {
          final res = await diseaseRepository.editDiseaseImage(
              image: selectedImage!, kode: diseaseDetails!.kode);
          if (res.isLeft()) {
            unloadingState();
            showErrorSnackbar(title: "Penyakit gagal untuk diperbarui");
            return;
          }
        }

        final res = await diseaseRepository.editDisease(
            kode: diseaseDetails!.kode, penyakit: penyakit);
        res.fold(
          (l) => showErrorSnackbar(title: "Penyakit gagal untuk diperbarui"),
          (r) => Get.back(result: true),
        );
      } else {
        if (selectedImage == null) {
          unloadingState();
          showErrorSnackbar(title: "Gambar tidak boleh kosong");
          return;
        }

        final addDisease =
            await diseaseRepository.addDisease(disease: penyakit);

        addDisease.fold((l) {
          unloadingState();
          showErrorSnackbar(title: "Penyakit gagal untuk ditambahkan");
        }, (r) async {
          final res = await diseaseRepository.addDiseaseImage(
            image: selectedImage!,
            kode: r.kode,
          );
          res.fold(
            (l) => showErrorSnackbar(title: "Penyakit gagal untuk ditambahkan"),
            (r) => Get.back(result: true),
          );
        });
      }
    }
  }

  DiseaseDetails? diseaseDetails;
  late final Map<String, dynamic>? initialData;

  @override
  void onInit() {
    diseaseDetails = Get.arguments;
    if (diseaseDetails != null) {
      initialData = {
        "disease_code": diseaseDetails!.kode,
        "disease": diseaseDetails!.penyakit,
      };
    } else {
      initialData = null;
    }

    super.onInit();
  }
}
