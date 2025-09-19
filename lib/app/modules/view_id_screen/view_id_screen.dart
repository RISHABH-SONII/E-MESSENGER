import 'package:e_messenger/app/modules/profile_screen/profile_controller.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ViewIdScreen extends StatelessWidget {
  ViewIdScreen({super.key});
  final ProfileController controller = Get.find<ProfileController>();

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
                "All Id",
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: controller.profileDataList.length,
                itemBuilder: (context, index) {
                  final profile = controller.profileDataList[index];
                  return Obx(() => IdList(
                        name: profile.student_name ?? "",
                        id: profile.student_number.toString(),
                        isSelected: controller.profileDataList[index].tab_active_status ?? 00,
                        onTap: () {
                          // controller.profileDataList[index].tab_active_status = index;
                          controller.updateStatusStudent(
                            studentMainId: controller.profileDataList[index].student_main_id,
                            status: controller.profileDataList[index].tab_active_status == 0 ? 1 : 0,
                          );

                          print("++++++++++++++${controller.profileDataList[index].student_main_id}");
                          print("++++++++++++++${controller.profileDataList[index].tab_active_status}");
                        },
                      ));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IdList extends StatelessWidget {
  final String name;
  final String id;
  final int isSelected;
  final VoidCallback onTap;

  const IdList({
    Key? key,
    required this.name,
    required this.id,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8), // Less circular corner
          border: Border.all(
            color: isSelected.isOdd ? AppColors.Purple.withOpacity(0.4) : Colors.grey.shade300,
            width: 1,
          ),
        ),
        margin: const EdgeInsets.symmetric(vertical: 6.0),
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Text(
              "$id - $name",
              style: AppFonts.IbmPlexSans.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: isSelected.isOdd ? AppColors.Purple : AppColors.Blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
