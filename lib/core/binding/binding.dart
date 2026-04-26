import 'package:get/get.dart';
import '../../feature/splashpart/controler.dart';
import '../../feature/auth/controler/logincontroler.dart';
import '../../feature/auth/controler/signup_controller.dart';
import '../../feature/auth/controler/verification_controller.dart';
import '../../feature/homepart/controler/home_controller.dart';


class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashController(), fenix: true);
    Get.lazyPut(() => LoginController(), fenix: true);
    Get.lazyPut(() => SignupController(), fenix: true);
    Get.lazyPut(() => VerificationController(), fenix: true);
    Get.lazyPut(() => HomeController(), fenix: true);

  }
}
