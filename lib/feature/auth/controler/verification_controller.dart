import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/route/app_route.dart';

class VerificationController extends GetxController {
  final pinController = TextEditingController();
  final isCodeSent = false.obs;
  final email = "john.doe@example.com".obs; // This would typically come from SignupController or arguments

  void sendCode() {
    // Logic to send code
    isCodeSent.value = true;
    Get.snackbar(
      "Code Sent",
      "We have sent a verification code to your email.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  void verifyEmail() {
    // Logic to verify email
    if (pinController.text.length == 4) {
      showSuccessDialog();
    } else {
      Get.snackbar(
        "Invalid Code",
        "Please enter the 4-digit verification code.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void showSuccessDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
        child: Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Success Icon
              Container(
                width: 80.w,
                height: 80.h,
                decoration: const BoxDecoration(
                  color: Color(0xFF5DBE2E),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 50.sp,
                ),
              ),
              SizedBox(height: 32.h),
              // Message
              Text(
                'Email Successfully\nVerified',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF1A1A1A),
                  fontSize: 20.sp,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 32.h),
              // Done Button
              SizedBox(
                width: double.infinity,
                height: 48.h,
                child: ElevatedButton(
                  onPressed: () => Get.offAllNamed(AppRoutes.signin), // Or home
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5DBE2E),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Done',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  void resendCode() {
    Get.snackbar(
      "Code Resent",
      "A new verification code has been sent.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue,
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    pinController.dispose();
    super.onClose();
  }
}
