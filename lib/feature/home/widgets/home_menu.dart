// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:sipar_mobile/feature/home/controller/home_controller.dart';

class HomeMenu extends StatelessWidget {
  const HomeMenu({
    super.key,
    required this.menu,
    this.color,
    required this.userType,
    required this.index,
  });

  final Menu menu;
  final int index;
  final Color? color;
  final UserType userType;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: ValueKey("key_menu_$index"),
      onTap: () => Get.toNamed(menu.route, arguments: userType),
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        padding: const EdgeInsets.symmetric(vertical: 12),
        width: double.infinity,
        decoration: BoxDecoration(
          color: color ?? Colors.blue[300],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          menu.title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 24,
          ),
        ),
      ),
    );
  }
}

class Menu {
  final String title;
  final String route;
  Menu({
    required this.title,
    required this.route,
  });
}
