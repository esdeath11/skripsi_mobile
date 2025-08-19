import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/solution_edit/symptoms_input/controller/symptoms_input_controller.dart';

class SymptomsInputBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(getIt<SymptomsInputController>());
  }
}
