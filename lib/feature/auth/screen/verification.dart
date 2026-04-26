import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../../core/global_widget/custom_button.dart';
import '../../../core/global_widget/custom_auth_scaffold.dart';
import '../../../core/route/app_route.dart';
import '../controler/verification_controller.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VerificationController());

    return CustomAuthScaffold(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 76.h),
            
            // Envelope Icon Box
            Container(
              width: 64.w,
              height: 64.h,
              decoration: ShapeDecoration(
                color: const Color(0xFF1A1A1A),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
              child: Icon(
                Icons.email_outlined,
                color: const Color(0xFFDC143C),
                size: 32.sp,
              ),
            ),
            
            SizedBox(height: 48.h),

            // Title
            const CustomText(
              text: 'Verify Your Email',
              fontSize: 30,
              fontWeight: FontWeight.w700,
              fontFamily: 'Segoe UI',
              textAlign: TextAlign.center,
            ),
            
            SizedBox(height: 12.h),

            // Subtitle
            Obx(() => Column(
              children: [
                CustomText(
                  text: 'We sent a 4-digit code to',
                  fontSize: 16,
                  color: const Color(0xFFA0A0A0),
                  fontFamily: 'Segoe UI',
                  textAlign: TextAlign.center,
                ),
                CustomText(
                  text: controller.email.value,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Segoe UI',
                  textAlign: TextAlign.center,
                ),
              ],
            )),

            SizedBox(height: 48.h),

            // 4-Digit Code Input
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) => Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: Container(
                  width: 50.w,
                  height: 50.h,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(width: 1, color: Color(0xFFCACACA)),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  child: TextField(
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF999999),
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    decoration: const InputDecoration(
                      counterText: "",
                      border: InputBorder.none,
                    ),
                    onChanged: (value) {
                      if (value.length == 1) {
                        // Append to pinController
                        if (controller.pinController.text.length > index) {
                          var text = controller.pinController.text.split('');
                          text[index] = value;
                          controller.pinController.text = text.join();
                        } else {
                          controller.pinController.text += value;
                        }
                        
                        if (index < 3) {
                          FocusScope.of(context).nextFocus();
                        }
                      }
                      if (value.isEmpty) {
                        // Remove from pinController
                        if (controller.pinController.text.length > index) {
                          var text = controller.pinController.text.split('');
                          text[index] = '';
                          controller.pinController.text = text.join();
                        }
                        
                        if (index > 0) {
                          FocusScope.of(context).previousFocus();
                        }
                      }
                    },
                  ),
                ),
              )),
            ),

            SizedBox(height: 48.h),

            // Verify Button
            CustomButton(
              text: 'Verify Email',
              onTap: () => Get.toNamed(AppRoutes.info),
            ),

            SizedBox(height: 24.h),

            // Resend link
            Center(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "Didn't receive code?",
                      style: GoogleFonts.poppins(
                        color: const Color(0xFFA0A0A0),
                        fontSize: 14.sp,
                      ),
                    ),
                    const TextSpan(text: ' '),
                    WidgetSpan(
                      child: GestureDetector(
                        onTap: controller.resendCode,
                        child: Text(
                          'Resend',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
