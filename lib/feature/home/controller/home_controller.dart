import 'package:get/get.dart';
import 'package:sipar_mobile/controller/base_controller.dart';

enum UserType {
  petani,
  pakar,
}

class HomeController extends BaseController {
  final Rx<UserType> _currentUser = UserType.petani.obs;

  UserType get currentUser => _currentUser.value;

  void changeUser(UserType userType) {
    _currentUser.value = userType;
  }
}
