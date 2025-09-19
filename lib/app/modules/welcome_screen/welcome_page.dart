import 'dart:typed_data';

import 'package:dots_indicator/dots_indicator.dart';
import 'package:e_messenger/app/modules/video_show_screen/video_player_screen.dart';
import 'package:e_messenger/app/modules/welcome_screen/welcome_page_controller.dart';
import 'package:e_messenger/app/routes/app_pages.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WelcomePage extends StatelessWidget {
  WelcomePage({super.key});
  final controller = Get.put(WelcomePageController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: Get.height,
            width: Get.width,
            decoration: const BoxDecoration(
              color: Colors.transparent,
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/welcomeScreen.png'),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 110),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: Get.height / 3.8,
                    child: GetBuilder<WelcomePageController>(
                      builder: (controller) {
                        return controller.noticeBoardList != null && controller.noticeBoardList.isNotEmpty
                            ? PageView.builder(
                                controller: controller.pageController,
                                itemCount: controller.noticeBoardList.length,
                                itemBuilder: (context, index) {
                                  final content = controller.noticeBoardList[index];
                                  final type = content.document_type;
                                  final path = content.document_link;

                                  if (type == 'IMAGE') {
                                    return GestureDetector(
                                      onTap: () {},
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: Image.network(
                                          path!,
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    );
                                  } /*else if (type == 'VIDEO' || type == 'YOUTUBE') {
                                    return GestureDetector(
                                      onTap: () {
                                        Get.to(() => VideoPlayerScreen(videoUrl: path!));
                                      },
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: Stack(
                                          children: [
                                            FutureBuilder<Uint8List?>(
                                              future: controller.generateVideoThumbnail(path!),
                                              builder: (context, snapshot) {
                                                if (snapshot.connectionState == ConnectionState.done) {
                                                  if (snapshot.hasData) {
                                                    return Image.memory(
                                                      snapshot.data!,
                                                      fit: BoxFit.fill,
                                                    );
                                                  } else {
                                                    return Container(
                                                      color: Colors.black,
                                                      child: Center(
                                                        child: Image.asset(
                                                          "assets/images/thumbnail.jpg",
                                                          fit: BoxFit.contain,
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                } else {
                                                  return Center(child: CircularProgressIndicator());
                                                }
                                              },
                                            ),
                                            Center(
                                              child: Icon(
                                                Icons.play_circle_fill,
                                                color: Colors.white,
                                                size: 50,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }*/
                                  else if (type == 'VIDEO' || type == 'YOUTUBE') {
                                    print("44444444444 ${"https://img.youtube.com/vi/${getYoutubeVideoId(path!)}/hqdefault.jpg"}");
                                    return GestureDetector(
                                      onTap: () {
                                        Get.to(() => VideoPlayerScreen(videoUrl: path!));
                                      },
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: Stack(
                                          children: [
                                            if (type == 'YOUTUBE')
                                              // Display YouTube thumbnail
                                              Container(
                                                child: Image.network(
                                                  'https://img.youtube.com/vi/${getYoutubeVideoId(path!)}/hqdefault.jpg',
                                                  height: 250,
                                                  width: double.infinity,
                                                  fit: BoxFit.fill,
                                                  errorBuilder: (context, error, stackTrace) {
                                                    return Container(
                                                      color: Colors.black,
                                                      child: Center(
                                                        child: Image.asset(
                                                          "assets/images/thumbnail.jpg",
                                                          fit: BoxFit.contain,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              )
                                            else
                                              FutureBuilder<Uint8List?>(
                                                future: controller.generateVideoThumbnail(path!),
                                                builder: (context, snapshot) {
                                                  if (snapshot.connectionState == ConnectionState.done) {
                                                    if (snapshot.hasData) {
                                                      return Container(
                                                        child: Image.network(
                                                          "${content.thumbnails}",
                                                          height: 250,
                                                          width: double.infinity,
                                                          fit: BoxFit.fill,
                                                          errorBuilder: (context, error, stackTrace) {
                                                            return Container(
                                                              color: Colors.black,
                                                              child: Center(
                                                                child: Image.asset(
                                                                  "assets/images/thumbnail.jpg",
                                                                  fit: BoxFit.contain,
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        ),
                                                      );
                                                    } else {
                                                      return Container(
                                                        color: Colors.black,
                                                        child: Center(
                                                          child: Image.asset(
                                                            "assets/images/thumbnail.jpg",
                                                            fit: BoxFit.contain,
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  } else {
                                                    return Center(child: CircularProgressIndicator());
                                                  }
                                                },
                                              ),
                                            Center(
                                              child: Icon(
                                                Icons.play_circle_fill,
                                                color: Colors.white,
                                                size: 50,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  } else if (type == 'PDF') {
                                    return GestureDetector(
                                      onTap: () {
                                        Get.toNamed(Routes.pdfViewer, arguments: {
                                          "pdfUrl": content.document_link,
                                          "type": content.document_type,
                                        });
                                      },
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: Container(
                                          color: Colors.grey[300],
                                          child: Image.network(
                                            controller.noticeBoardList[index].thumbnails ?? "",
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              // If thumbnail fails to load, show asset image
                                              return Image.asset(
                                                'assets/images/pdf_thumnail.png', // Update with your asset path
                                                fit: BoxFit.cover,
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    );
                                  } else {
                                    return Container(); // Handle unsupported types
                                  }
                                },
                                onPageChanged: (value) {
                                  controller.currentPageIndex = value;
                                  controller.update(); // Trigger a rebuild
                                },
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Container(
                                  color: Colors.black,
                                  child: Text(""),
                                ),
                              );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 18),
                    child: GetBuilder<WelcomePageController>(
                      builder: (controller) {
                        return DotsIndicator(
                          mainAxisAlignment: MainAxisAlignment.start,
                          dotsCount: controller.noticeBoardList != null && controller.noticeBoardList.isNotEmpty ? controller.noticeBoardList.length : 1, // Ensure dotsCount is at least 1
                          position: controller.currentPageIndex,
                          decorator: const DotsDecorator(
                            color: Colors.white24,
                            activeColor: AppColors.Yellow,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          GetBuilder<WelcomePageController>(
            builder: (controller) {
              return controller.parntID.value != "0"
                  ? Positioned(
                      bottom: 60,
                      right: 30,
                      child: ElevatedButton(
                        onPressed: () {
                          Future.delayed(Duration(milliseconds: 100), () {
                            Get.toNamed(
                              Routes.dashboard, /*arguments: {"schoolName": controller.schName}*/
                            );
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.Yellow,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        ),
                        child: Text(
                          "Next",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    )
                  : Positioned(
                      bottom: 60,
                      right: 30,
                      child: ElevatedButton(
                          onPressed: () {
                            SecureStorage().deleteAllData();
                            Get.offAllNamed(Routes.login);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.Yellow,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                          ),
                          child: Text(
                            "Exit",
                            style: TextStyle(color: Colors.white),
                          )),
                    );
            },
          )
        ],
      ),
    );
  }
}

String getYoutubeVideoId(String url) {
  final Uri uri = Uri.parse(url);
  if (uri.host.contains('youtube.com')) {
    return uri.queryParameters['v'] ?? '';
  } else if (uri.host.contains('youtu.be')) {
    return uri.pathSegments.last;
  }
  return '';
}
