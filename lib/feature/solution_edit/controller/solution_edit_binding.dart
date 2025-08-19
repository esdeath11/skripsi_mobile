import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/solution_edit/controller/solution_edit_controller.dart';

class SolutionEditBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => getIt<SolutionEditController>());
  }
}
