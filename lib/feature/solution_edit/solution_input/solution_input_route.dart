import 'package:get/get.dart';
import 'package:sipar_mobile/feature/solution_edit/solution_input/controller/solution_input_binding.dart';
import 'package:sipar_mobile/feature/solution_edit/solution_input/view/solution_input_page.dart';

final solutionInputRoute = GetPage(
  name: SolutionInputPage.route,
  page: () => const SolutionInputPage(),
  binding: SolutionInputBinding(),
);
