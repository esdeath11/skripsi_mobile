import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/disease_details/controller/disease_details_controller.dart';

class DiseaseDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(getIt<DiseaseDetailsController>());
  }
}
