import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/solution_list/controller/solution_list_controller.dart';

class SolutionListBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(getIt<SolutionListController>());
  }
}
