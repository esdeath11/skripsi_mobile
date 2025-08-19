import 'package:get/route_manager.dart';
import 'package:sipar_mobile/feature/disease_details/controller/disease_details_binding.dart';
import 'package:sipar_mobile/feature/disease_details/view/disease_details_page.dart';

final diseaseDetailsRoute = GetPage(
  name: DiseaseDetailsPage.route,
  page: () => const DiseaseDetailsPage(),
  binding: DiseaseDetailsBinding(),
);
