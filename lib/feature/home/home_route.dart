import 'package:get/route_manager.dart';
import 'package:sipar_mobile/feature/home/controller/home_binding.dart';
import 'package:sipar_mobile/feature/home/view/home_page.dart';

final homeRoute = GetPage(
  name: HomePage.route,
  page: () => const HomePage(),
  binding: HomeBinding(),
);
