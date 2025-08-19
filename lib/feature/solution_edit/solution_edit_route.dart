import 'package:get/get.dart';
import 'package:sipar_mobile/feature/solution_edit/controller/solution_edit_binding.dart';
import 'package:sipar_mobile/feature/solution_edit/view/solution_edit_page.dart';

final solutionEditRoute = GetPage(
  name: SolutionEditPage.route,
  page: () => const SolutionEditPage(),
  binding: SolutionEditBinding(),
);
