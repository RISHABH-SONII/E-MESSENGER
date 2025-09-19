import 'package:blur/blur.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_pages.dart';
import '../utils/app_fonts.dart';

/// Dialog
void logoutDialog(
  String title,
  TextStyle titleStyle,
) {
  Get.dialog(
    Stack(children: [
      ///BLUR SCREEN WIDGET
      GestureDetector(
        onTap: () => Get.back(),
        child: const Blur(
          blur: 3,
          child: SizedBox(
            height: double.maxFinite,
            width: double.maxFinite,
          ),
        ),
      ),

      ///DIALOG BOX
      Center(
        child: Material(
          color: Colors.transparent,
          child: SizedBox(
            width: Get.width,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 40),
              height: Get.height / 7,
              width: Get.width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              ///DIALOG TITLE
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const SizedBox(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: titleStyle,
                        ),
                      ],
                    ),
                  ),

                  /// divider
                  const Divider(
                    color: Colors.black12,
                  ),

                  ///buttons
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ///cancel button
                        GestureDetector(onTap: () => Get.back(), child: Text('Cancel', style: titleStyle)),

                        Container(
                          height: 25,
                          width: 1,
                          decoration: BoxDecoration(color: Colors.black12),
                        ),

                        ///LogOut button
                        GestureDetector(
                            onTap: () {
                              SecureStorage().deleteAllData();
                              Get.offAllNamed(Routes.login);
                            },
                            child: Text(
                              'Logout',
                              style: AppFonts.PublicaSans.copyWith(fontSize: 16, color: Colors.red),
                            )),
                      ],
                    ),
                  ), // Use the dynamic message
                  const SizedBox(),
                ],
              ),
            ),
          ),
        ),
      ),
    ]),
  );
}
