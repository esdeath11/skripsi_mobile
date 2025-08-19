import 'package:get/get.dart';
import 'package:sipar_mobile/feature/symptoms_edit/controller/symptoms_edit_binding.dart';
import 'package:sipar_mobile/feature/symptoms_edit/view/symptoms_edit_page.dart';

final symptomsEditRoute = GetPage(
  name: SymptomsEditPage.route,
  page: () => const SymptomsEditPage(),
  binding: SymptomsEditBinding(),
);
