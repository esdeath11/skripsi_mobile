import 'package:get/get.dart';
import 'package:sipar_mobile/feature/case_input/controller/case_input_binding.dart';
import 'package:sipar_mobile/feature/case_input/view/case_input_page.dart';

final caseInputRoute = GetPage(
  name: CaseInputPage.route,
  page: () => const CaseInputPage(),
  binding: CaseInputBinding(),
);
