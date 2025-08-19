import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';
import 'package:sipar_mobile/data/models/symptoms_details.dart';
import 'package:sipar_mobile/data/repository/symptoms_repository.dart';
import 'package:sipar_mobile/feature/home/controller/home_controller.dart';

class SymptomsDetailController extends BaseController {
  SymptomsDetailController(this.symptomsRepository);
  final SymptomsRepository symptomsRepository;

  late final String symptomsId;

  Rxn<SymptomsDetails> symptomsDetails = Rxn();

  late final UserType userType;

  bool get isPakar => userType == UserType.pakar;
  @override
  void onInit() {
    symptomsId = Get.arguments['symptomsId'];
    userType = Get.arguments['userType'];
    getSymptomsDetails();
    super.onInit();
  }

  Future<void> deleteSymptoms() async {
    loadingState();
    final result = await symptomsRepository.deleteSymptoms(
      kode: symptomsId,
    );

    result.fold((l) {
      unloadingState();
      showErrorBottomSheet(message: l.message, onRetry: () => deleteSymptoms());
    }, (r) {
      Get.back(result: true);
    });
  }

  Future<void> getSymptomsDetails() async {
    loadingState();
    // await Future.delayed(const Duration(milliseconds: 500));
    final result =
        await symptomsRepository.getSymptomsDetails(symptomsId: symptomsId);
    result.fold(
      (failure) {
        errorState();
        showErrorBottomSheet(
          message: failure.message,
          onRetry: getSymptomsDetails,
        );
      },
      (solution) {
        unerrorState();
        symptomsDetails.value = solution;
      },
    );
    unloadingState();
  }
}
