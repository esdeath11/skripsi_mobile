import 'package:get/route_manager.dart';
import 'package:sipar_mobile/feature/solution_list/controller/solution_list_binding.dart';
import 'package:sipar_mobile/feature/solution_list/view/solution_list_page.dart';

final solutionListRoute = GetPage(
  name: SolutionListPage.route,
  page: () => const SolutionListPage(),
  binding: SolutionListBinding(),
);
