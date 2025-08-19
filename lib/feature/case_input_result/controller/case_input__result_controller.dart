import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';
import 'package:sipar_mobile/data/models/calculation_result.dart';
import 'package:sipar_mobile/data/models/disease.dart';
import 'package:sipar_mobile/data/models/symptoms.dart';
import 'package:sipar_mobile/data/repository/case_input_repository.dart';
import 'package:sipar_mobile/data/repository/disease_repository.dart';
import 'package:sipar_mobile/data/repository/solution_repository.dart';
import 'package:sipar_mobile/feature/solution_edit/view/solution_edit_page.dart';

class CaseInputResultController extends BaseController {
  final CaseInputRepository caseInputRepository;
  final SolutionRepository solutionRepository;
  final DiseaseRepository diseaseRepository;
  CaseInputResultController(
    this.caseInputRepository,
    this.solutionRepository,
    this.diseaseRepository,
  );

  RxList<CalculationResult> calculationResultList = <CalculationResult>[].obs;
  RxList<Disease> diseaseList = <Disease>[].obs;
  RxBool showAll = false.obs;

  late final List<Symptoms> symptomsIdList;

  @override
  void onInit() {
    symptomsIdList = Get.arguments as List<Symptoms>;
    getResult();
    super.onInit();
  }

  navigateToRevise(String solusiId) async {
    loadingState();
    final res =
        await solutionRepository.getSolutionDetails(solutionId: solusiId);
    unloadingState();
    res.fold(
      (l) => showErrorSnackbar(title: l.message),
      (r) => Get.toNamed(
        SolutionEditPage.route,
        arguments: {
          "solutionDetails": r,
          "isEdit": false,
        },
      )?.then(
        (value) => getResult(),
      ),
    );
  }

  getResult() async {
    loadingState();
    final result = await caseInputRepository
        .getCalculation(symptomsIdList.map((e) => e.kode).toList());
    result.fold(
      (failure) {
        errorState();
        showErrorBottomSheet(
          message: failure.message,
          onRetry: getResult,
        );
        unloadingState();
      },
      (r) {
        calculationResultList.value = r;
        getDisease();
      },
    );
  }

  getDisease() async {
    final result = await diseaseRepository.getDiseaseList();
    result.fold(
      (failure) {
        errorState();
        showErrorBottomSheet(
          message: failure.message,
          onRetry: getResult,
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
