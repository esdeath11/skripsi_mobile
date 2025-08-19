import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';
import 'package:sipar_mobile/data/models/symptoms.dart';
import 'package:sipar_mobile/data/repository/symptoms_repository.dart';
import 'package:sipar_mobile/feature/home/controller/home_controller.dart';

class SymptomsListController extends BaseController {
  SymptomsListController(this.symptomsRepository);
  final SymptomsRepository symptomsRepository;

  RxList<Symptoms> symptomsList = <Symptoms>[].obs;

  late final UserType userType;

  bool get isPakar => userType == UserType.pakar;

  @override
  void onInit() {
    userType = Get.arguments as UserType;
    getSymptomsList();
    super.onInit();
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
        symptomsList.value = r;
      },
    );
    unloadingState();
  }
}
