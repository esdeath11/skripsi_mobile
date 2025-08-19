import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/disease_edit/controller/disease_edit_controller.dart';

class DiseaseEditBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => getIt<DiseaseEditController>());
  }
}
