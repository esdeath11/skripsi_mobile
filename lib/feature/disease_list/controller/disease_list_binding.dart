import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/disease_list/controller/disease_list_controller.dart';

class DiseaseListBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(getIt<DiseaseListController>());
  }
}
