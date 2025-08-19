import 'package:get/route_manager.dart';
import 'package:sipar_mobile/feature/symptoms_list/controller/symptoms_list_binding.dart';
import 'package:sipar_mobile/feature/symptoms_list/view/symptoms_list_page.dart';

final symptomsListRoute = GetPage(
  name: SymptomsListPage.route,
  page: () => const SymptomsListPage(),
  binding: SymptomsListBinding(),
);
