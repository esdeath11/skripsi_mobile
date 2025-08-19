import 'package:get/get.dart';
import 'package:sipar_mobile/feature/disease_edit/controller/disease_edit_binding.dart';
import 'package:sipar_mobile/feature/disease_edit/view/disease_edit_page.dart';

final diseaseEditRoute = GetPage(
  name: DiseaseEditPage.route,
  page: () => const DiseaseEditPage(),
  binding: DiseaseEditBinding(),
);
