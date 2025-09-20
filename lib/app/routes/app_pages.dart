import 'package:e_messenger/app/modules/chat_screen/chat_binding.dart';
import 'package:e_messenger/app/modules/chat_screen/chat_screen.dart';
import 'package:e_messenger/app/modules/dashboard_screen/dashboard_binding.dart';
import 'package:e_messenger/app/modules/dashboard_screen/dashboard_screen.dart';
import 'package:e_messenger/app/modules/detail_screen/detail_screen_bindings.dart';
import 'package:e_messenger/app/modules/detail_screen/detail_screen_new.dart';
import 'package:e_messenger/app/modules/emessenger_screen/emessenger_bindings.dart';
import 'package:e_messenger/app/modules/emessenger_screen/emessenger_page.dart';
import 'package:e_messenger/app/modules/fee_screen/fee_binding.dart';
import 'package:e_messenger/app/modules/fee_screen/fee_screen.dart';
import 'package:e_messenger/app/modules/home_screen/home_binding.dart';
import 'package:e_messenger/app/modules/home_screen/home_screen.dart';
import 'package:e_messenger/app/modules/individual_chat/individual_chat_binding.dart';
import 'package:e_messenger/app/modules/individual_chat/individual_chat_screen.dart';
import 'package:e_messenger/app/modules/login_screen/login_bindings.dart';
import 'package:e_messenger/app/modules/login_screen/login_screen.dart';
import 'package:e_messenger/app/modules/otp_screen/otp_bindings.dart';
import 'package:e_messenger/app/modules/otp_screen/otp_page.dart';
import 'package:e_messenger/app/modules/pdf_screens/pdf_viewer_binding.dart';
import 'package:e_messenger/app/modules/pdf_screens/pdf_viewer_screen.dart';
import 'package:e_messenger/app/modules/profile_screen/profile_binding.dart';
import 'package:e_messenger/app/modules/profile_screen/profile_screen.dart';
import 'package:e_messenger/app/modules/splash_screen/splash_screen.dart';
import 'package:e_messenger/app/modules/splash_screen/splash_screen_bindings.dart';
import 'package:e_messenger/app/modules/support_screen/support_binding.dart';
import 'package:e_messenger/app/modules/support_screen/support_screen.dart';
import 'package:e_messenger/app/modules/view_id_screen/view_id_binding.dart';
import 'package:e_messenger/app/modules/view_id_screen/view_id_screen.dart';
import 'package:e_messenger/app/modules/web%20view_screen/web_view.dart';
import 'package:e_messenger/app/modules/web%20view_screen/web_view_binding.dart';
import 'package:e_messenger/app/modules/welcome_screen/welcome_page.dart';
import 'package:e_messenger/app/modules/welcome_screen/welcome_page_bindings.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:upgrader/upgrader.dart';

part './app_routes.dart';

abstract class AppPages {
  // static const initialRoute = Routes.splashScreen;
  static final routes = [
    GetPage(
        name: Routes.eMessanger,
        page: () => EmessengerScreen(),
        binding: EmessengerBinding(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 260)),
    GetPage(
        name: Routes.splashScreen,
        page: () => SplashScreen(),
        binding: SplashScreenBinding(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 260)),
    GetPage(
        name: Routes.login,
        page: () => UpgradeAlert(upgrader: Upgrader(), child: LoginScreen()),
        binding: LoginBindings(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 260)),
    GetPage(
        name: Routes.otp,
        page: () => OtpPage(),
        binding: OtpBindings(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 260)),
    GetPage(
        name: Routes.welcomePage,
        page: () => UpgradeAlert(upgrader: Upgrader(), child: WelcomePage()),
        binding: WelcomePageBindings(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 260)),
    GetPage(
        name: Routes.dashboard,
        page: () => DashboardScreen(),
        binding: DashboardBinding(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 260)),
    GetPage(
        name: Routes.home,
        page: () => HomeScreen(),
        binding: HomeBinding(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 260)),
    GetPage(
        name: Routes.profile,
        page: () => ProfileScreen(),
        binding: ProfileBinding(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 260)),
    GetPage(
        name: Routes.feePage,
        page: () => FeeScreen(),
        binding: FeeBinding(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 260)),
    GetPage(
        name: Routes.viewIDPage,
        page: () => ViewIdScreen(),
        binding: ViewIDBinding(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 260)),
    GetPage(
        name: Routes.pdfViewer,
        page: () => MyPdfViewer(),
        binding: PdfBinding(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 260)),
    GetPage(
      name: Routes.detailScreen,
      page: () => DetailScreenNew(),
      //page: () => DetailScreenPage(),
      binding: DetailScreenBindings(),
    ),
    GetPage(
      name: Routes.chatScreen,
      page: () => ChatScreen(),
      binding: ChatBinding(),
    ),
    GetPage(
      name: Routes.individualChat,
      page: () => IndividualChatScreen(),
      binding: IndividualChatBinding(),
    ),
    GetPage(
        name: Routes.webViewScreen,
        page: () => WebViewScreen(),
        binding: WebViewBinding()),
    GetPage(name: Routes.support, page: () => SupportScreen(), binding: SupportBinding()),
  ];
}
