import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/case_input/controller/case_input_controller.dart';

class CaseInputBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(getIt<CaseInputController>());
  }
}
