import 'dart:developer';

import 'package:e_messenger/app/modules/fee_screen/fee_controller.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:e_messenger/app/utils/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class FeeScreen extends StatelessWidget {
  FeeScreen({Key? key}) : super(key: key);
  final controller = Get.put(FeeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
              child: Text(
                Strings.outstandingFee,
                style: AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.bold, fontSize: 19, color: AppColors.Blue),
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
            Expanded(
              child: Obx(() {
                // Check if the loader should be shown
                if (controller.showLoader.value) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: Colors.pink,
                      backgroundColor: Colors.white,
                    ),
                  );
                }
                // Check if the fee data list is empty
                if (controller.feeDataList.isEmpty) {
                  return Center(
                    child: Text(
                      "No Record Found",
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  );
                }
                // Display the ListView if there are items
                return ListView.builder(
                  itemCount: controller.feeDataList.length,
                  itemBuilder: (context, index) {
                    final fee = controller.feeDataList[index];
                    String formatDueDate(String? dateString) {
                      if (dateString == null || dateString.isEmpty) {
                        return '';
                      }
                      try {
                        // Parse the date from the API
                        DateTime parsedDate = DateFormat('dd/MM/yyyy').parse(dateString);
                        return DateFormat('dd-MMM-yyyy').format(parsedDate);
                      } catch (e) {
                        return dateString;
                      }
                    }

                    print("scholarNo------ ${fee.scholar_no}");
                    print("sudentMail----- ${fee.student!.student_email}");
                    var formattedDate = formatDueDate(fee.duedate);
                    print("sudentMail----- $formattedDate");
                    print("sudentMail----- ${fee.duedate}");
                    return FeeCard(
                      studentId: fee.scholar_no ?? 0,
                      name: fee.student?.student_name ?? "",
                      sessionDetails: fee.session_detail ?? "",
                      term: fee.term.toString(),
                      dueDate: formattedDate,
                      outstandingFees: fee.outstandingfees ?? 0,
                      status: "",
                      studentDOB: fee.student?.student_dob ?? "",
                      studentMail: fee.student?.student_email ?? "",
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class FeeCard extends StatelessWidget {
  final String name;
  final int studentId;
  final String status;
  final String term;
  final String dueDate;
  final int outstandingFees;
  final String sessionDetails;
  final String studentDOB;
  final String studentMail;
  final FeeController controller = Get.put(FeeController());
  FeeCard({
    Key? key,
    required this.name,
    required this.studentId,
    required this.term,
    required this.dueDate,
    required this.outstandingFees,
    required this.sessionDetails,
    required this.studentDOB,
    required this.studentMail,
    required this.status,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print("111111122222 ${studentMail}");
    print("111111122222 ${studentDOB}");
    print("111111122222 ${studentId}");
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text("$studentId ", style: AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.Purple)),
                    Text("-", style: AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.Purple)),
                    Text(" $name", style: AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.Purple)),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.Yellow,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                    child: GestureDetector(
                      onTap: () {
                        log("url tap");
                        controller.launchPaymentUrl(studentId: studentId, studentDOB: studentDOB, studentMAil: studentMail);
                      },
                      child: Text(
                        "Pay now",
                        style: AppFonts.IbmPlexSans.copyWith(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                )
              ],
            ),
            outstandingFees != 0 ? Text(sessionDetails, style: AppFonts.IbmPlexSans.copyWith(fontSize: 17, color: AppColors.Blue)) : SizedBox(),
            outstandingFees != 0 ? Text("Term ${term}", style: AppFonts.IbmPlexSans.copyWith(fontSize: 15, color: AppColors.Blue, fontWeight: FontWeight.bold)) : SizedBox(),
            SizedBox(height: 5),
            outstandingFees != 0
                ? Row(
                    children: [
                      Expanded(flex: 2, child: Text(Strings.outstandingFee, style: AppFonts.IbmPlexSans.copyWith(fontSize: 17, color: AppColors.Red))),
                      Expanded(flex: 2, child: Text(": $outstandingFees", style: AppFonts.IbmPlexSans.copyWith(fontSize: 17, color: AppColors.Red))),
                    ],
                  )
                : SizedBox(),
            outstandingFees != 0
                ? Row(
                    children: [
                      Expanded(flex: 2, child: Text("${Strings.dueDate}", style: AppFonts.IbmPlexSans.copyWith(fontSize: 17, color: AppColors.Blue))),
                      Expanded(flex: 2, child: Text(": $dueDate", style: AppFonts.IbmPlexSans.copyWith(fontSize: 17, color: AppColors.Blue))),
                    ],
                  )
                : SizedBox(),
          ],
        ),
      ),
    );
  }
}
