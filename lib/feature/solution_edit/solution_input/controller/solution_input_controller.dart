import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';

class SolutionInputController extends BaseController {
  List<String> solutionList = [];

  @override
  void onInit() {
    solutionList = Get.arguments;
    super.onInit();
  }
}
