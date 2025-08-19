import 'package:get/route_manager.dart';
import 'package:sipar_mobile/feature/symptoms_details/controller/symptoms_details_binding.dart';
import 'package:sipar_mobile/feature/symptoms_details/view/symptoms_details_page.dart';

final symptomsnDetailsRoute = GetPage(
  name: SymptomsDetailPage.route,
  page: () => const SymptomsDetailPage(),
  binding: SymptomsDetailsBinding(),
);
