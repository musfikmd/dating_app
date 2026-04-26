import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class BlockedUserScreen extends StatelessWidget {
  const BlockedUserScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                    'Block',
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
                    // Section Title
                    SizedBox(height: 8.h),
                    Text(
                      'Blocked user',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Container(
                      width: double.infinity,
                      height: 2.h,
                      color: const Color(0xFFFBE5FB).withOpacity(0.2), // Adjusted opacity for dark theme
                    ),
                    SizedBox(height: 24.h),

                    // Blocked Users List
                    _buildBlockedUserItem(
                      'Aubrey',
                      'https://placehold.co/58x58',
                      'jun 2,2025',
                    ),
                    _buildBlockedUserItem(
                      'Kristin',
                      'https://placehold.co/58x58',
                      'jun 2,2025',
                    ),
                    _buildBlockedUserItem(
                      'Kristin',
                      'https://placehold.co/58x58',
                      'jun 2,2025',
                    ),
                    _buildBlockedUserItem(
                      'Kristin',
                      'https://placehold.co/58x58',
                      'jun 2,2025',
                    ),
                    
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBlockedUserItem(String name, String imageUrl, String date) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          // Avatar with Status
          Stack(
            children: [
              Container(
                width: 58.w,
                height: 58.w,
                decoration: ShapeDecoration(
                  image: DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(29.r),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 12.w,
                  height: 12.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFF41BB41),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.w),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 12.w),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(Icons.check_circle, color: const Color(0xFF41BB41), size: 14.sp),
                  ],
                ),
                SizedBox(height: 4.h),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Blocked on: ',
                        style: GoogleFonts.poppins(
                          color: const Color(0xFFBDBDBD),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      TextSpan(
                        text: date,
                        style: GoogleFonts.poppins(
                          color: const Color(0xFFBDBDBD),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Unblock Button
          GestureDetector(
            onTap: () {
              // Handle unblock
              Get.snackbar('Success', '$name unblocked successfully');
            },
            child: Container(
              width: 80.w,
              padding: EdgeInsets.symmetric(vertical: 6.h),
              decoration: ShapeDecoration(
                color: const Color(0xFFDC143C),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              child: Center(
                child: Text(
                  'Unblock',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
