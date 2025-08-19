import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';
import 'package:sipar_mobile/data/models/disease.dart';
import 'package:sipar_mobile/data/repository/disease_repository.dart';
import 'package:sipar_mobile/feature/home/controller/home_controller.dart';

class DiseaseListController extends BaseController {
  DiseaseListController(this.diseaseRepository);
  final DiseaseRepository diseaseRepository;

  RxList<Disease> diseaseList = <Disease>[].obs;
  late final UserType userType;

  bool get isPakar => userType == UserType.pakar;

  @override
  void onInit() {
    getDiseaseList();
    userType = Get.arguments as UserType;
    super.onInit();
  }

  Future<void> getDiseaseList() async {
    loadingState();
    // await Future.delayed(const Duration(milliseconds: 500));
    final result = await diseaseRepository.getDiseaseList();
    result.fold(
      (failure) {
        errorState();
        showErrorBottomSheet(
          message: failure.message,
          onRetry: getDiseaseList,
        );
      },
      (diseases) {
        unerrorState();
        diseaseList.value = diseases;
      },
    );
    unloadingState();
  }
}
