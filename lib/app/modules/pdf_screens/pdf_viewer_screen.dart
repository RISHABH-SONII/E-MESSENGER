import 'package:e_messenger/app/modules/pdf_screens/pdf_viewer_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class MyPdfViewer extends StatelessWidget {
  MyPdfViewer({super.key});
  XpdfViewController controller = Get.put(XpdfViewController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('PDF Viewer'),
        ),
        body: Container(child: SfPdfViewer.network('${controller.pdfFilePath}')));
  }
}
