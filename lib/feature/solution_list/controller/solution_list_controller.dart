import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';
import 'package:sipar_mobile/data/models/disease.dart';
import 'package:sipar_mobile/data/models/solution.dart';
import 'package:sipar_mobile/data/repository/disease_repository.dart';
import 'package:sipar_mobile/data/repository/solution_repository.dart';
import 'package:sipar_mobile/feature/home/controller/home_controller.dart';

class SolutionListController extends BaseController {
  SolutionListController(this.solutionRepository, this.diseaseRepository);
  final SolutionRepository solutionRepository;
  final DiseaseRepository diseaseRepository;

  RxList<Solution> solutionList = <Solution>[].obs;
  RxList<Disease> diseaseList = <Disease>[].obs;
  @override
  void onInit() {
    userType = Get.arguments as UserType;
    getSolutionList();
    super.onInit();
  }

  late final UserType userType;

  Future<void> getSolutionList() async {
    loadingState();
    final result = await solutionRepository.getSolutonList();
    result.fold(
      (failure) {
        unloadingState();
        errorState();
        showErrorBottomSheet(
          message: failure.message,
          onRetry: getSolutionList,
        );
      },
      (r) {
        solutionList.value = r;
        getDiseaseList();
      },
    );
  }

  Future<void> getDiseaseList() async {
    final result = await diseaseRepository.getDiseaseList();
    result.fold(
      (failure) {
        errorState();
        showErrorBottomSheet(
          message: failure.message,
          onRetry: getSolutionList,
        );
      },
      (r) {
        unerrorState();
        diseaseList.value = r;
      },
    );
    unloadingState();
  }
}
