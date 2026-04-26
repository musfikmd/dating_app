import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../../core/global_widget/custom_textfield.dart';
import '../../../core/global_widget/custom_button.dart';
import '../../../core/global_widget/custom_auth_scaffold.dart';
import '../../../core/utility/imagePath.dart';
import '../../../core/route/app_route.dart';
import '../controler/signup_controller.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());

    return CustomAuthScaffold(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 50.h), // Reduced from 76.h
            // Logo
            Container(
              width: 90.w,
              height: 90.h,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage(ImagePath.logo),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 35.h), // Moved down as requested
            
            const CustomText(
              text: 'Create an account',
              fontSize: 22,
              fontWeight: FontWeight.w500,
              fontFamily: 'Poppins',
              color: Color(0xFFFDF6FF),
            ),
            
            SizedBox(height: 10.h), // Reduced from 16.h to compensate
            
            // Name Field
            CustomTextField(
              label: 'Name',
              hintText: 'Enter your Name',
              controller: controller.nameController,
              prefixIcon: Icon(Icons.person_outline, color: const Color(0xFF9F9F9F), size: 20.sp),
            ),
            SizedBox(height: 10.h), // Reduced from 16.h

            // Email Field
            CustomTextField(
              label: 'Email',
              hintText: 'Enter your Email',
              controller: controller.emailController,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icon(Icons.email_outlined, color: const Color(0xFF9F9F9F), size: 20.sp),
            ),
            SizedBox(height: 10.h), // Reduced from 16.h
            
            // Password Field
            Obx(() => CustomTextField(
              label: 'Password',
              hintText: 'Enter your Password',
              controller: controller.passwordController,
              isPassword: true,
              isPasswordVisible: controller.isPasswordVisible.value,
              onSuffixIconPressed: controller.togglePasswordVisibility,
              prefixIcon: Icon(Icons.lock_outline, color: const Color(0xFF9F9F9F), size: 20.sp),
            )),
            SizedBox(height: 10.h), // Reduced from 16.h

            // Confirm Password Field
            Obx(() => CustomTextField(
              label: 'Confirm Password',
              hintText: 'Enter Confirm Password',
              controller: controller.confirmPasswordController,
              isPassword: true,
              isPasswordVisible: controller.isConfirmPasswordVisible.value,
              onSuffixIconPressed: controller.toggleConfirmPasswordVisibility,
              prefixIcon: Icon(Icons.lock_outline, color: const Color(0xFF9F9F9F), size: 20.sp),
            )),
            
            SizedBox(height: 16.h),
            
            // Terms and Privacy
            Row(
              children: [
                Obx(() => GestureDetector(
                  onTap: controller.toggleAgreement,
                  child: Container(
                    width: 24.w,
                    height: 24.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFBDBDBD), width: 1),
                      color: controller.isAgreed.value ? const Color(0xFFDC143C) : Colors.transparent,
                    ),
                    child: controller.isAgreed.value 
                        ? Icon(Icons.check, color: Colors.white, size: 16.sp) 
                        : null,
                  ),
                )),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'I agree to the',
                          style: GoogleFonts.poppins(color: const Color(0xFFBDBDBD), fontSize: 14.sp),
                        ),
                        const TextSpan(text: ' '),
                        TextSpan(
                          text: 'Terms',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        const TextSpan(text: ' '),
                        TextSpan(
                          text: 'and',
                          style: GoogleFonts.poppins(color: const Color(0xFFBDBDBD), fontSize: 14.sp),
                        ),
                        const TextSpan(text: ' '),
                        TextSpan(
                          text: 'Privacy policy',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 20.h), // Reduced from 24.h

            // Signup Button
            CustomButton(
              text: 'Sign Up',
              onTap: () => Get.toNamed(AppRoutes.verification),
            ),

            SizedBox(height: 24.h), // Pulls the footer up

            // Footer (Login link)
            Center(
              child: GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.signin),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Already have an account?',
                        style: GoogleFonts.poppins(
                          color: const Color(0xFFCACACA),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const TextSpan(text: ' '),
                      TextSpan(
                        text: 'Login',
                        style: GoogleFonts.poppins(
                          color: const Color(0xFFF3F3F3),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            SizedBox(height: 30.h), // Enough space for home indicator
          ],
        ),
      ),
    );
  }
}
