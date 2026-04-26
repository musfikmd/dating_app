import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../../core/global_widget/custom_textfield.dart';
import '../../../core/global_widget/custom_button.dart';
import '../../../core/global_widget/custom_social_button.dart';
import '../../../core/global_widget/custom_auth_scaffold.dart';
import '../../../core/utility/imagePath.dart';
import '../../../core/route/app_route.dart';
import '../controler/logincontroler.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return CustomAuthScaffold(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 76.h),
            // Logo
            Container(
              width: 100.w,
              height: 100.h,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage(ImagePath.logo),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 38.h),
            
            // Email Field
            CustomTextField(
              label: 'Email',
              hintText: 'Enter your Name',
              controller: controller.emailController,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icon(Icons.email_outlined, color: const Color(0xFF9F9F9F), size: 20.sp),
            ),
            SizedBox(height: 20.h),
            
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
            
            SizedBox(height: 16.h),
            
            // Forgot Password
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () => print('Forgot Password tapped'),
                child: const CustomText(
                  text: 'Forgot Password?',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
            
            SizedBox(height: 32.h),

            // Login Button
            CustomButton(
              text: 'Login',
              onTap: () => Get.toNamed(AppRoutes.home),
            ),

            SizedBox(height: 32.h),

            // Social Login Divider
            Row(
              children: [
                Expanded(child: Container(height: 1, color: const Color(0xFFD9D9D9))),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: const CustomText(
                    text: 'Or Login With',
                    fontSize: 16,
                    color: Color(0xFF999999),
                    fontFamily: 'Poppins',
                  ),
                ),
                Expanded(child: Container(height: 1, color: const Color(0xFFD9D9D9))),
              ],
            ),

            SizedBox(height: 32.h),

            // Google Signup Button
            CustomSocialButton(
              text: 'Signup with Google',
              iconUrl: "https://www.gstatic.com/images/branding/product/2x/googleg_48dp.png",
              onTap: controller.signupWithGoogle,
            ),

            SizedBox(height: 40.h),

            // Footer (Signup link)
            Center(
              child: GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.signup),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Don’t have an account?',
                        style: GoogleFonts.poppins(
                          color: const Color(0xFFA19EA1),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const TextSpan(text: ' '),
                      TextSpan(
                        text: 'Sign up',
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
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
