import 'package:get/get.dart';
import 'package:sipar_mobile/config/injector/injector.dart';
import 'package:sipar_mobile/feature/symptoms_edit/controller/symptoms_edit_controller.dart';

class SymptomsEditBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => getIt<SymptomsEditController>());
  }
}
