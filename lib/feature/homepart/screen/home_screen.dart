import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/global_widget/custom_button.dart';
import '../../../core/global_widget/custom_text.dart';
import '../controler/home_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFF111111),
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(
                "assets/images/home.png",
                fit: BoxFit.cover,
              ),
            ),
            
            // Dark Overlay
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xB2212121),
                ),
              ),
            ),

            // Content
            Positioned(
              left: 26.w,
              top: 64.h,
              right: 26.w,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomText(
                    text: 'Welcome to',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Poppins',
                    color: Colors.white,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  CustomText(
                    text: 'Seeking Forever ',
                    fontSize: 36,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Poppins',
                    color: const Color(0xFFFFCAD4),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  CustomText(
                    text: 'It’s time to experience daeing in a way you never have before - prepare to find the extraordinary',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Poppins',
                    color: Colors.white,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Button
            Positioned(
              left: 24.w,
              bottom: 87.h,
              right: 24.w,
              child: CustomButton(
                text: 'Start seeking Forever ',
                onTap: controller.startSeeking,
              ),
            ),




          ],
        ),
      ),
    );
  }
}
