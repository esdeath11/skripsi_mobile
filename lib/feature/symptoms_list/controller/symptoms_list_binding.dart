import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/symptoms_list/controller/symptoms_list_controller.dart';

class SymptomsListBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(getIt<SymptomsListController>());
  }
}
