import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/symptoms_details/controller/symptoms_details_controller.dart';

class SymptomsDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(getIt<SymptomsDetailController>());
  }
}
