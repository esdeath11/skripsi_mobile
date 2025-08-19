import 'package:get/route_manager.dart';
import 'package:sipar_mobile/feature/disease_list/controller/disease_list_binding.dart';
import 'package:sipar_mobile/feature/disease_list/view/disease_list_page.dart';

final diseaseListRoute = GetPage(
  name: DiseaseListPage.route,
  page: () => const DiseaseListPage(),
  binding: DiseaseListBinding(),
);
