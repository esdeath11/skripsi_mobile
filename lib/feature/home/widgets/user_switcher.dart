import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sipar_mobile/feature/home/controller/home_controller.dart';

class UserSwitcher extends GetView<HomeController> {
  const UserSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: Colors.grey[200],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            UserSwitcherItem(
              key: const ValueKey("key_change_1"),
              isActive: controller.currentUser == UserType.petani,
              title: "Petani",
              onTap: () => controller.changeUser(UserType.petani),
            ),
            UserSwitcherItem(
              key: const ValueKey("key_change_2"),
              isActive: controller.currentUser == UserType.pakar,
              title: "Pakar",
              onTap: () => controller.changeUser(UserType.pakar),
            ),
          ],
        ),
      ),
    );
  }
}

class UserSwitcherItem extends StatelessWidget {
  const UserSwitcherItem({
    super.key,
    required this.isActive,
    required this.title,
    required this.onTap,
  });

  final bool isActive;
  final String title;
  final Function() onTap;
  @override
  Widget build(BuildContext context) {
    if (isActive) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: Colors.grey[400],
        ),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      );
    } else {
      return InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
        ),
      );
    }
  }
}
