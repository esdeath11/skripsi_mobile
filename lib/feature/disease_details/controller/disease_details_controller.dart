import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';
import 'package:sipar_mobile/data/models/disease_details.dart';
import 'package:sipar_mobile/data/repository/disease_repository.dart';
import 'package:sipar_mobile/feature/home/controller/home_controller.dart';

class DiseaseDetailsController extends BaseController {
  DiseaseDetailsController(this.diseaseRepository);
  final DiseaseRepository diseaseRepository;

  late final String diseaseId;
  late final UserType userType;

  bool get isPakar => userType == UserType.pakar;

  Rxn<DiseaseDetails> diseaseDetails = Rxn();
  @override
  void onInit() {
    diseaseId = Get.arguments['diseaseId'];
    userType = Get.arguments['userType'];
    getDiseaseDetails();
    super.onInit();
  }

  Future<void> deleteDisease() async {
    loadingState();
    final result = await diseaseRepository.deleteDisease(kode: diseaseId);

    result.fold((l) {
      unloadingState();
      showErrorBottomSheet(message: l.message, onRetry: () => deleteDisease());
    }, (r) {
      Get.back(result: true);
    });
  }

  Future<void> getDiseaseDetails() async {
    loadingState();
    // await Future.delayed(const Duration(milliseconds: 500));
    final result =
        await diseaseRepository.getDiseaseDetails(diseaseId: diseaseId);
    result.fold(
      (failure) {
        errorState();
        showErrorBottomSheet(
          message: failure.message,
          onRetry: getDiseaseDetails,
        );
      },
      (details) {
        unerrorState();
        diseaseDetails.value = details;
      },
    );
    unloadingState();
  }
}
