import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/solution_details/controller/solution_details_controller.dart';

class SolutionDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(getIt<SolutionDetailsController>());
  }
}
