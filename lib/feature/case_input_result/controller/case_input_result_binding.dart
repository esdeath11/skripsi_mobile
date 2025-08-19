import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/case_input_result/controller/case_input__result_controller.dart';

class CaseInputResultBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(getIt<CaseInputResultController>());
  }
}
