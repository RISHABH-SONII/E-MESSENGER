import 'package:blur/blur.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Dialog
void loginDialog(String title, String message, TextStyle titleStyle, TextStyle messageStyle) {
  Get.dialog(
    Stack(children: [
      const Blur(
        blur: 6,
        child: SizedBox(
          height: double.maxFinite,
          width: double.maxFinite,
        ),
      ),
      Center(
        child: Material(
          color: Colors.transparent,
          child: SizedBox(
            width: Get.width,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 18),
              height: 90,
              width: Get.width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 38,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: Get.width / 25,
                        ),
                        Image.asset(
                          "assets/images/alert.png",
                          color: Colors.red,
                          height: 21,
                          width: 21,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          title,
                          style: titleStyle,
                        ),
                        const Spacer(),
                        InkWell(
                            onTap: () => Get.back(),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
                              child: Image.asset(
                                'assets/images/close.png',
                                height: 14,
                                width: 14,
                              ),
                            )) // Use the dynamic title
                      ],
                    ),
                  ),

                  /// divider
                  const Divider(
                    color: Colors.black12,
                  ),

                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 6.0, left: 20),
                        child: Text(
                          message,
                          style: messageStyle,
                        ),
                      ),
                      const Spacer(),
                    ],
                  ), // Use the dynamic message
                ],
              ),
            ),
          ),
        ),
      ),
    ]),
  );
}
