import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';
import 'package:sipar_mobile/data/models/solution.dart';
import 'package:sipar_mobile/data/models/solution_details.dart';
import 'package:sipar_mobile/data/repository/disease_repository.dart';
import 'package:sipar_mobile/data/repository/solution_repository.dart';
import 'package:sipar_mobile/data/repository/symptoms_repository.dart';
import 'package:sipar_mobile/feature/home/controller/home_controller.dart';

class SolutionDetailsController extends BaseController {
  SolutionDetailsController(
    this.solutionRepository,
    this.diseaseRepository,
    this.symptomsRepository,
  );
  final SolutionRepository solutionRepository;
  final SymptomsRepository symptomsRepository;
  final DiseaseRepository diseaseRepository;

  late final String solutionId;
  late final UserType userType;

  bool get isPakar => userType == UserType.pakar;

  RxList<Solution> solutionList = <Solution>[].obs;
  RxString diseaseName = "".obs;
  RxList<String> gejalaName = <String>[].obs;

  Rxn<SolutionDetails> solutionDetails = Rxn();
  @override
  void onInit() {
    solutionId = Get.arguments['solutionId'];
    userType = Get.arguments['userType'];
    getSolutionDetails();
    super.onInit();
  }

  getDisease(String diseaseId) async {
    final result =
        await diseaseRepository.getDiseaseDetails(diseaseId: diseaseId);
    result.fold(
      (l) {
        errorState();
        showErrorBottomSheet(
          message: l.message,
          onRetry: getSolutionDetails,
        );
      },
      (r) {
        diseaseName.value = r.penyakit ?? '';
      },
    );
  }

  getSymptoms(List<String> symptomsList) async {
    final result = await symptomsRepository.getSymptomsList();
    result.fold(
      (l) {
        errorState();
        showErrorBottomSheet(
          message: l.message,
          onRetry: getSolutionDetails,
        );
      },
      (r) {
        List<String> gejalaList = [];
        for (var symptom in symptomsList) {
          final sym = r.firstWhereOrNull((element) => element.kode == symptom);
          if (sym != null) {
            gejalaList.add(sym.gejala);
          }
        }
        gejalaName.value = gejalaList;
      },
    );
  }

  deleteSolution() async {
    loadingState();
    final result = await solutionRepository.deleteSolution(
      solutionId: solutionDetails.value?.kodeSolusi ?? '',
    );

    result.fold((l) {
      unloadingState();
      showErrorBottomSheet(message: l.message, onRetry: () => deleteSolution());
    }, (r) {
      Get.back(result: true);
    });
  }

  Future<void> getSolutionDetails() async {
    loadingState();
    final result =
        await solutionRepository.getSolutionDetails(solutionId: solutionId);
    await result.fold(
      (failure) {
        errorState();
        showErrorBottomSheet(
          message: failure.message,
          onRetry: getSolutionDetails,
        );
      },
      (solution) async {
        unerrorState();
        solutionDetails.value = solution;
        await getSymptoms(solution.kodeGejala.split(RegExp(r',\s*')));
        await getDisease(solution.kodePenyakit);
      },
    );
    unloadingState();
  }
}
