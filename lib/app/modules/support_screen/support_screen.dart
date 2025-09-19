import 'package:e_messenger/app/modules/support_screen/support_controller.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportScreen extends StatelessWidget {
  SupportScreen({super.key});
  final SupportController controller = Get.put(SupportController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: Column(children: [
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
              const SizedBox(
                width: 20,
              ),
              Text(
                //controller.title,
                "Support",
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
        Padding(
          padding: EdgeInsets.all(10),
          child: Text("Please Enter Problem with Your Child Name , Class , School Name and Registered Mobile No.",
              style: AppFonts.IbmPlexSans.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: 17,
              )),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextField(
                  controller: controller.queryController,
                  maxLines: 7, // Allows for multiple lines
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(8),
                    hintText: 'write here....',
                  ),
                  onChanged: (value) {
                    // Handle the input change if needed
                    /* item?.text = value;*/ // Assuming data_text stores the input
                    print("text area input value ${value}");
                    // value m aara h data value se data se kar jynge
                  },
                ),
              ),
              SizedBox(height: 15),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    controller.supportSendApi();
                  },
                  child: Text(
                    'Submit',
                    style: AppFonts.IbmPlexSans.copyWith(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    minimumSize: const Size(100, 40),
                  ),
                ),
              ),
            ],
          ),
        )
      ]),
    ));
  }
}
