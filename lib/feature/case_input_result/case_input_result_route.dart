import 'package:get/get.dart';
import 'package:sipar_mobile/feature/case_input_result/controller/case_input_result_binding.dart';
import 'package:sipar_mobile/feature/case_input_result/view/case_input_result_page.dart';

final caseInputResultRoute = GetPage(
  name: CaseInputResultPage.route,
  page: () => const CaseInputResultPage(),
  binding: CaseInputResultBinding(),
);
