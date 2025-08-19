import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/solution_edit/solution_input/controller/solution_input_controller.dart';

class SolutionInputBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(getIt<SolutionInputController>());
  }
}
