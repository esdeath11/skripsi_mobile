import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/case_input/view/case_input_page.dart';
import 'package:sipar_mobile/feature/disease_list/view/disease_list_page.dart';
import 'package:sipar_mobile/feature/home/controller/home_controller.dart';
import 'package:sipar_mobile/feature/home/widgets/home_menu.dart';
import 'package:sipar_mobile/feature/home/widgets/user_switcher.dart';
import 'package:sipar_mobile/feature/solution_list/view/solution_list_page.dart';
import 'package:sipar_mobile/feature/symptoms_list/view/symptoms_list_page.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  static const route = '/';

  @override
  Widget build(BuildContext context) {
    final List<Menu> menuList = [
      Menu(
        title: "Daftar Penyakit",
        route: DiseaseListPage.route,
      ),
      Menu(
        title: "Daftar Gejala",
        route: SymptomsListPage.route,
      ),
      Menu(
        title: "Daftar Solusi",
        route: SolutionListPage.route,
      ),
      Menu(
        title: "Input Kasus",
        route: CaseInputPage.route,
      ),
    ];

    return Scaffold(
        body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: Obx(
            () => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                const Text(
                  "SIPAR - Cabai",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 20),
                const UserSwitcher(),
                const Spacer(),
                ...List.generate(
                  menuList.length,
                  (index) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: HomeMenu(
                      menu: menuList[index],
                      index: index + 1,
                      userType: controller.currentUser,
                      color: menuList[index].title == "Input Kasus"
                          ? Colors.green[400]
                          : null,
                    ),
                  ),
                ).toList(),
                const Spacer(),
                const Text(
                  "Versi Aplikasi",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                ),
                const Text(
                  "1.0.0",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
