import 'package:e_messenger/app/modules/support_termNco_screen/support_term_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart'; // To render HTML content
import 'package:get/get.dart';

class WebViewScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // final Map<String, dynamic> args = Get.arguments as Map<String, dynamic>;
    // final String title = args['title'] ?? 'Details';
    // final String content = args['content'] ?? '';
    final SupportTermController controller = Get.put(SupportTermController());
    return Scaffold(
      appBar: AppBar(
        title: Text(controller.title),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Html(
            data: controller.content, // Rendering HTML content
          ),
        ),
      ),
    );
  }
}
