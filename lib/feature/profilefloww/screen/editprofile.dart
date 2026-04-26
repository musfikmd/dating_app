import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/edit_profile_controller.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditProfileController());

    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    'Edit profile',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Media Section
                    Text(
                      'Media',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      'Add up to 6 photo',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFFBDBDBD),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // Photo Grid
                    Obx(() => Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Primary Photo (Large)
                            Expanded(
                              flex: 2,
                              child: _buildPhotoBox(context, 0, height: 266.h, isPrimary: true),
                            ),
                            SizedBox(width: 12.w),
                            // Two smaller photos on the right
                            Expanded(
                              flex: 1,
                              child: Column(
                                children: [
                                  _buildPhotoBox(context, 1, height: 121.h),
                                  SizedBox(height: 24.h),
                                  _buildPhotoBox(context, 2, height: 121.h),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24.h),
                        // Bottom row of 3 smaller photos
                        Row(
                          children: [
                            Expanded(child: _buildPhotoBox(context, 3, height: 121.h)),
                            SizedBox(width: 16.w),
                            Expanded(child: _buildPhotoBox(context, 4, height: 121.h)),
                            SizedBox(width: 16.w),
                            Expanded(child: _buildPhotoBox(context, 5, height: 121.h)),
                          ],
                        ),
                      ],
                    )),

                    SizedBox(height: 24.h),

                    // Fields Section
                    _buildTextField('First Name', 'Amber Heard'),
                    _buildTextField('Heading', 'Naver Give up'),
                    _buildDropdownField('Location', 'Dhaka', Icons.location_on_outlined),
                    _buildDropdownField('Height', '137 cm', Icons.height),
                    _buildDropdownField('Weight', '160-165 kg', Icons.monitor_weight_outlined),
                    _buildDropdownField('Relationship Status', 'Divorced', Icons.favorite_outline),
                    _buildDropdownField('Children', '1', Icons.child_care),
                    _buildDropdownField('Education', 'HSC', Icons.school_outlined),
                    _buildDropdownField('Do you smoke?', 'Light smoker', Icons.smoke_free),
                    _buildDropdownField('Do you drink?', 'Social drinker', Icons.local_bar_outlined),
                    _buildDropdownField('Choose Your Profile', 'Attractive Profile', Icons.face_outlined),
                    _buildDropdownField('Religion', 'Christian', Icons.church_outlined),

                    // About me
                    Text(
                      'Tell us about yourself',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      width: double.infinity,
                      height: 120.h,
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF212121),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        'Making mistakes is better than faking perfection.',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),

                    SizedBox(height: 32.h),

                    // Save Button
                    GestureDetector(
                      onTap: () => controller.saveProfile(),
                      child: Container(
                        width: double.infinity,
                        height: 56.h,
                        decoration: BoxDecoration(
                          color: const Color(0xFFDC143C),
                          borderRadius: BorderRadius.circular(28.r),
                        ),
                        child: Center(
                          child: Text(
                            'Save',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoBox(BuildContext context, int index, {required double height, bool isPrimary = false}) {
    final controller = Get.find<EditProfileController>();
    final imagePath = controller.images[index];

    return GestureDetector(
      onTap: () => controller.pickImage(index),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: height,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: const Color(0xFF858585), width: 1),
              image: imagePath != null
                  ? DecorationImage(
                      image: FileImage(File(imagePath)),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: imagePath == null
                ? Center(
                    child: Container(
                      width: 24.w,
                      height: 24.w,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFF2EA),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.add, color: const Color(0xFFDC143C), size: 16.sp),
                    ),
                  )
                : (isPrimary
                    ? Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                            ),
                            borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.r)),
                          ),
                          child: Text(
                            'Primary Photo',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                    : null),
          ),
          if (imagePath != null)
            Positioned(
              top: -8.h,
              right: -8.w,
              child: GestureDetector(
                onTap: () => controller.removeImage(index),
                child: Container(
                  width: 20.w,
                  height: 20.w,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDC143C),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close, color: Colors.white, size: 14.sp),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          width: double.infinity,
          height: 48.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: const Color(0xFF212121),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
        SizedBox(height: 16.h),
      ],
    );
  }

  Widget _buildDropdownField(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          width: double.infinity,
          height: 48.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: const Color(0xFF212121),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 20.sp),
              SizedBox(width: 12.w),
              Text(
                value,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Spacer(),
              Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 20.sp),
            ],
          ),
        ),
        SizedBox(height: 16.h),
      ],
    );
  }
}
