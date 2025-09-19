import 'package:blur/blur.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Dialog
void otpDialog(String title, String message, TextStyle titleStyle, TextStyle messageStyle) {
  Get.dialog(
    Stack(children: [
      const Blur(
        blur: 6,
        child: SizedBox(
          height: double.maxFinite,
          width: double.maxFinite,
        ),
      ),
      Positioned(
        top: Get.height / 8.8,
        child: Column(
          children: [
            ///iMAGE ICON OF E-MESSENGER
            Center(
                child: Image.asset(
              'assets/images/e_messenger_Icon.png',
              height: 140,
              width: 148,
            )),
            SizedBox(height: Get.height / 8),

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

                              ///ALERT IMAGE
                              Image.asset(
                                "assets/images/alert.png",
                                color: Colors.red,
                                height: 21,
                                width: 21,
                              ),
                              const SizedBox(width: 10),

                              ///DIALOG MESSAGE
                              Text(
                                title,
                                style: titleStyle,
                              ),

                              const Spacer(),
                              InkWell(
                                  onTap: () => Get.back(),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
                                    child:

                                        ///CLOSE ICON IMAGE
                                        Image.asset(
                                      'assets/images/close.png',
                                      height: 14,
                                      width: 14,
                                    ),
                                  )) // Use the dynamic title
                            ],
                          ),
                        ),

                        /// DIVIDER
                        const Divider(
                          color: Colors.black12,
                        ),

                        ///LOWER TEXT OF DIALOG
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
                        ), // Use t
                        // he dynamic message
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ]),
  );
}
