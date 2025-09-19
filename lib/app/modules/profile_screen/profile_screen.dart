import 'package:e_messenger/app/modules/profile_screen/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../common_widgets/logout_dialog.dart';
import '../../routes/app_pages.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_fonts.dart';
import '../../utils/strings.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({Key? key}) : super(key: key);
  final controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Static section - non-scrollable
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
              child: Text(
                Strings.profile,
                style: AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.Blue),
              ),
            ),
            Divider(
              height: 1,
              thickness: 1,
              color: Colors.grey.shade300,
            ),
            const SizedBox(height: 10),

            // Scrollable section starts here
            Expanded(
              // Use Expanded to ensure the scrollable area takes up the remaining space
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: SizedBox(
                        height: 150,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true, // Ensure ListView takes only as much space as needed
                          physics: const AlwaysScrollableScrollPhysics(), // Disable scrolling for this ListView
                          itemCount: controller.profileDataList.length,
                          itemBuilder: (context, index) {
                            final profile = controller.profileDataList[index];
                            final phoneNumber = profile.student_family_mobile_number?.toString().split(',').first.trim() ?? "";
                            return ProfileCard(
                              name: profile.student_name ?? "",
                              phoneNumber: phoneNumber,
                              idNumber: profile.student_number.toString(),
                              color: Color(int.parse(profile.color?.replaceFirst('#', '0xff') ?? "0xFFFF49AE")),
                              schoolName: profile.sch_short_nm ?? "",
                              studentEmail: profile.student_email ?? "",
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: ListView.builder(
                        shrinkWrap: true, // Ensure this ListView takes only as much space as needed
                        physics: const NeverScrollableScrollPhysics(), // Disable scrolling for this ListView
                        itemCount: controller.schoolDataList.length,
                        itemBuilder: (context, index) {
                          final school = controller.schoolDataList[index];
                          return SchoolCard(
                            name: school.sch_nm ?? "",
                            address: school.address ?? "",
                            phone: school.contact_no ?? "",
                            website: school.website ?? "",
                            email: school.email_id ?? "",
                            imageUrl: school.logo_img ?? "",
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(Routes.support);
                            },
                            child: Row(
                              children: [
                                Image.asset('assets/images/support_logo.png'),
                                const SizedBox(width: 8),
                                Text(
                                  Strings.support,
                                  style: AppFonts.PublicaSans.copyWith(fontSize: 16, color: AppColors.Blue),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 15),
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(
                                Routes.webViewScreen,
                                arguments: {"title": " Terms & Conditions", "content": controller.supportData?.term_condition ?? ''},
                              );
                            },
                            child: Row(
                              children: [
                                Image.asset('assets/images/terms&co_logo.png'),
                                const SizedBox(width: 8),
                                Text(
                                  Strings.term,
                                  style: AppFonts.PublicaSans.copyWith(fontSize: 16, color: AppColors.Blue),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 15),
                          GestureDetector(
                            onTap: () => logoutDialog(
                              Strings.cnfLogout,
                              AppFonts.PublicaSans.copyWith(fontSize: 16, color: AppColors.Blue),
                            ),
                            child: SizedBox(
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.logout,
                                    color: AppColors.PurpleSecond,
                                    size: 22,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    Strings.logout,
                                    style: AppFonts.PublicaSans.copyWith(fontSize: 16, color: AppColors.Blue),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final String name;
  final String phoneNumber;
  //final IconData profileImage;
  final String idNumber;
  final String studentEmail;
  final String schoolName;
  final Color color;

  const ProfileCard({
    required this.name,
    required this.phoneNumber,
    required this.idNumber,
    required this.studentEmail,
    required this.schoolName,
    //required this.profileImage,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 390,
      child: Card(
        color: Colors.white,
        elevation: 0.3,
        child: Padding(
          padding: const EdgeInsets.only(top: 10, left: 5, right: 5, bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: color,
                radius: 23,
                child: const Icon(
                  Icons.person,
                  size: 30,
                  color: Colors.white,
                ),
              ),
              const SizedBox(
                width: 15,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(idNumber, style: AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(
                    phoneNumber,
                    style: AppFonts.PublicaSans.copyWith(fontSize: 16, color: AppColors.grey2),
                  ),
                  Text(
                    studentEmail,
                    style: AppFonts.PublicaSans.copyWith(fontSize: 14, color: AppColors.grey2),
                  ),
                  Text(
                    schoolName,
                    style: AppFonts.PublicaSans.copyWith(fontSize: 14, color: AppColors.grey2),
                  ),
                  const SizedBox(height: 5,),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 4, right: 4),
                      child: Text(
                        name,
                        style: AppFonts.PublicaSans.copyWith(color: AppColors.Blue, fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SchoolCard extends StatelessWidget {
  final String name;
  final String address;
  final String phone;
  final String website;
  final String email;
  final String imageUrl;

  const SchoolCard({
    required this.name,
    required this.address,
    required this.phone,
    required this.website,
    required this.email,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      // margin: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.network(imageUrl, height: 200, width: double.infinity, fit: BoxFit.fill),
            ),
            const SizedBox(height: 10),
            Text(name, style: AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(address, style: AppFonts.PublicaSans.copyWith(fontSize: 14, color: AppColors.grey2)),
            Text(phone, style: AppFonts.PublicaSans.copyWith(fontSize: 14, color: AppColors.Blue)),
            Text(website, style: AppFonts.PublicaSans.copyWith(fontSize: 14, color: AppColors.Blue)),
            Text(email, style: AppFonts.PublicaSans.copyWith(fontSize: 14, color: AppColors.grey2)),
          ],
        ),
      ),
    );
  }
}
