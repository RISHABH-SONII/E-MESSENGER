import 'package:e_messenger/app/modules/web%20view_screen/web_view_controller.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart'; // To render HTML content
import 'package:get/get.dart';

class WebViewScreen extends StatelessWidget {
  final WebViewScreenController controller = Get.put(WebViewScreenController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Row(
                  children: [
                    GestureDetector(
                      child: Icon(Icons.arrow_back),
                      onTap: () {
                        Get.back();
                      },
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Text(
                      controller.title,
                      style: AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.Blue),
                    ),
                  ],
                ),
              ),
              Divider(
                height: 1,
                thickness: 1,
                color: Colors.grey.shade300,
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Html(
                  data: controller.content, // Rendering HTML content
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
