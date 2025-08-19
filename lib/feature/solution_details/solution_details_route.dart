import 'package:get/route_manager.dart';
import 'package:sipar_mobile/feature/solution_details/controller/solution_details_binding.dart';
import 'package:sipar_mobile/feature/solution_details/view/solution_details_page.dart';

final solutionDetailsRoute = GetPage(
  name: SolutionDetailsPage.route,
  page: () => const SolutionDetailsPage(),
  binding: SolutionDetailsBinding(),
);
