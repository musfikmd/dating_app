import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../../core/global_widget/custom_button.dart';
import '../controler/info_controller.dart';
import '../../../core/route/app_route.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(InfoController());

    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 14.h),
                // Status Bar Placeholder

                SizedBox(height: 40.h),

                // Header Section
                Center(
                  child: Column(
                    children: [
                      const CustomText(
                        text: 'Seeking Forever',
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Poppins',
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 16.h),
                      const CustomText(
                        text: 'Profile Setup',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Poppins',
                        color: Color(0xFFDC143C),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 45.h),

                // Progress Bar
                Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 8.h,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD6D6),
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    Container(
                      width: 22.w, // Initial progress
                      height: 8.h,
                      decoration: BoxDecoration(
                        color: const Color(0xFFDC143C),
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 32.h),

                // Date of Birth Section
                const CustomText(
                  text: ' Date of Birth?',
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Poppins',
                ),
                SizedBox(height: 16.h),
                const CustomText(
                  text: 'This is how it will appear on Seeking Forever. You can always change it later.',
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Poppins',
                  color: Color(0xFFBDBDBD),
                ),

                SizedBox(height: 24.h),

                // DOB Input Field
                const CustomText(
                  text: 'Your Date of Birth',
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Manrope',
                ),
                SizedBox(height: 8.h),
                Container(
                  width: double.infinity,
                  height: 48.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFF212121),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: const Color(0xFF757575)),
                  ),
                  child: TextField(
                    controller: controller.dobController,
                    style: GoogleFonts.manrope(
                      color: Colors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Type 10 / 12 / 2000',
                      hintStyle: GoogleFonts.manrope(
                        color: const Color(0xFFBDBDBD),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                const CustomText(
                  text: 'Enter your birthday to unlock your love journey.',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Manrope',
                  color: Color(0xFF757575),
                ),

                SizedBox(height: 24.h),

                // Religion Section
                const CustomText(
                  text: 'What your religion?',
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Poppins',
                ),
                SizedBox(height: 24.h),
                const CustomText(
                  text: 'Religion',
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Manrope',
                ),
                SizedBox(height: 8.h),
                GestureDetector(
                  onTap: () => showReligionDialog(context, controller),
                  child: Container(
                    width: double.infinity,
                    height: 48.h,
                    padding: EdgeInsets.all(14.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFF212121),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: const Color(0xFF757575)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Obx(() => CustomText(
                          text: controller.selectedReligion.value,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Manrope',
                          color: const Color(0xFFBDBDBD),
                        )),
                        Icon(Icons.keyboard_arrow_down, color: const Color(0xFFBDBDBD), size: 24.sp),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 100.h),

                // Continue Button
                Center(
                  child: CustomButton(
                    text: 'Continue',
                    onTap: () => Get.toNamed(AppRoutes.profiletype),
                    width: 335.w,
                  ),
                ),
                
                SizedBox(height: 20.h),
                
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showReligionDialog(BuildContext context, InfoController controller) {
    final religions = [
      'Agnostic', 'Atheist', 'Christian', 'FLDS', 'Hindu', 
      'Jewish', 'Mormon', 'Pagan', 'Scientologist', 'Other'
    ];

    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: 230.w,
          padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 35.h),
          decoration: ShapeDecoration(
            color: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: religions.map((religion) {
                return Obx(() {
                  bool isSelected = controller.selectedReligion.value == religion;
                  return GestureDetector(
                    onTap: () {
                      controller.updateReligion(religion);
                      Get.back();
                    },
                    child: Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(bottom: 8.h),
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                      decoration: ShapeDecoration(
                        color: isSelected ? const Color(0xFFDC143C) : Colors.transparent,
                        shape: RoundedRectangleBorder(
                          side: isSelected 
                            ? BorderSide.none 
                            : const BorderSide(width: 1, color: Color(0xFF757575)),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                      child: CustomText(
                        text: religion,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Manrope',
                        color: Colors.white,
                      ),
                    ),
                  );
                });
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
