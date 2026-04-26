import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../feature/splashpart/screen.dart';
import '../../feature/auth/screen/login.dart';
import '../../feature/auth/screen/signup.dart';
import '../../feature/auth/screen/verification.dart';
import '../../feature/homepart/screen/home_screen.dart';
import '../../feature/homepart/screen/details.dart';
import '../../feature/profileset/screen/info.dart';
import '../../feature/profileset/screen/profiletype.dart';
import '../../feature/profilefloww/screen/fulprofile.dart';
import '../../feature/profilefloww/screen/preview.dart';
import '../../feature/profilefloww/screen/editprofile.dart';
import '../../feature/profilefloww/screen/notify.dart';
import '../../feature/profilefloww/screen/blockeduser.dart';
import '../../feature/profilefloww/screen/help_and_support.dart';

// Import placeholders for screens
// Note: These will be implemented in their respective feature folders
class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen(this.title, {super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('Welcome to $title')),
    );
  }
}

class AppRoutes {
  static const String splash = '/splash';
  static const String signin = '/signin';
  static const String signup = '/signup';
  static const String verification = '/verification';
  static const String home = '/home';
  static const String datelist = '/datelist';
  static const String info = '/info';
  static const String profiletype = '/profiletype';
  static const String fulprofile = '/fulprofile';
  static const String preview = '/preview';
  static const String editprofile = '/editprofile';
  static const String notify = '/notify';
  static const String blockeduser = '/blockeduser';
  static const String helpsupport = '/helpsupport';

  static List<GetPage> routes = [
    GetPage(
      name: splash,
      page: () => const SplashScreen(),
      transition: Transition.fade,
    ),
    GetPage(
      name: signin,
      page: () => const LoginScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: signup,
      page: () => const SignupScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: verification,
      page: () => const VerificationScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: info,
      page: () => const InfoScreen(),
      transition: Transition.rightToLeft,
    ),
    // GetPage(
    //   name: profiletype,
    //   page: () => const ProfileTypeScreen(),
    //   transition: Transition.rightToLeft,
    // ),
    GetPage(
      name: home,
      page: () => const HomeScreen(),
      transition: Transition.fade,
    ),
    GetPage(
      name: datelist,
      page: () => const DateListScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: fulprofile,
      page: () => const FulProfileScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: preview,
      page: () => const PreviewScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: editprofile,
      page: () => const EditProfileScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: notify,
      page: () => const NotifyScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: blockeduser,
      page: () => const BlockedUserScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: helpsupport,
      page: () => const HelpAndSupportScreen(),
      transition: Transition.rightToLeft,
    ),
  ];
}
