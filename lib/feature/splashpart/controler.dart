import 'package:get/get.dart';
import '../../core/route/app_route.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _navigateToHome();
  }

  void _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 4));
    Get.offAllNamed(AppRoutes.signin); 
  }
}
