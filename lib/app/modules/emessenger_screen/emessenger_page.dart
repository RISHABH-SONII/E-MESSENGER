import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'emessenger_controller.dart';

class EmessengerScreen extends GetView<EmessengerController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Obx(() => Container(
              child: Text(controller.obj),
            )),
      ),
    );
  }
}
