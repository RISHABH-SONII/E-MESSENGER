import 'package:e_messenger/app/modules/dashboard_screen/dashboard_controller.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:e_messenger/app/utils/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({Key? key}) : super(key: key);
  final controller = Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => controller.screens[controller.currentIndex.value]),
      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30.0),
              topRight: Radius.circular(30.0),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 0,
                blurRadius: 10,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30.0),
              topRight: Radius.circular(30.0),
            ),
            child: BottomNavigationBar(
              currentIndex: controller.currentIndex.value,
              onTap: (index) => controller.changeTabIndex(index),
              selectedItemColor: AppColors.Red,
              unselectedItemColor: Colors.grey[400],
              backgroundColor: Colors.transparent,
              elevation: 0,
              selectedLabelStyle: AppFonts.IbmPlexSans.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              unselectedLabelStyle: AppFonts.IbmPlexSans.copyWith(
                fontWeight: FontWeight.normal,
                fontSize: 12,
              ),
              showSelectedLabels: true,
              showUnselectedLabels: true,
              type: BottomNavigationBarType.fixed,
              iconSize: 28,
              items: [
                BottomNavigationBarItem(
                    icon: const ImageIcon(
                      AssetImage('assets/images/home_sc_logo.png'),
                      size: 32,
                    ),
                    label: Strings.home),
                BottomNavigationBarItem(
                    icon: const ImageIcon(
                      AssetImage('assets/images/profile_sc_logo.png'),
                      size: 32,
                    ),
                    label: Strings.profile),
                BottomNavigationBarItem(
                    icon: const ImageIcon(
                      AssetImage('assets/images/feeScreen_logo.png'),
                      size: 32,
                    ),
                    label: Strings.fee),
                BottomNavigationBarItem(
                    icon: const ImageIcon(
                      AssetImage('assets/images/viewId_sc_logo.png'),
                      size: 32,
                    ),
                    label: Strings.viewId),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
