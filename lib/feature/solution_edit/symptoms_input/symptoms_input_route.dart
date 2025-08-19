import 'package:get/get.dart';
import 'package:sipar_mobile/feature/solution_edit/symptoms_input/controller/symptoms_input_binding.dart';
import 'package:sipar_mobile/feature/solution_edit/symptoms_input/view/symptoms_input_page.dart';

final symptomsInputRoute = GetPage(
  name: SymptomsInputPage.route,
  page: () => const SymptomsInputPage(),
  binding: SymptomsInputBinding(),
);
