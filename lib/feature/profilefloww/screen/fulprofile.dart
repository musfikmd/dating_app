import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/route/app_route.dart';

class FulProfileScreen extends StatelessWidget {
  const FulProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050505),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    // Profile Title with Edit Icon
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.only(
                        top: 8.h,
                        left: 20.w,
                        right: 20.w,
                        bottom: 12.h,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Profile',
                            style: GoogleFonts.manrope(
                              color: const Color(0xFFF9FAFB),
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              height: 1.20,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Get.toNamed(AppRoutes.editprofile),
                            child: Icon(
                              Icons.edit_note,
                              color: Colors.white,
                              size: 28.sp,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        children: [
                          // User Profile Card
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              vertical: 24.h,
                              horizontal: 12.w,
                            ),
                            decoration: ShapeDecoration(
                              color: const Color(0xFF121212),
                              shape: RoundedRectangleBorder(
                                side: const BorderSide(
                                  width: 1,
                                  color: Color(0xFF595959),
                                ),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              shadows: const [
                                BoxShadow(
                                  color: Color(0x05000000),
                                  blurRadius: 4,
                                  offset: Offset(0, 4),
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () => Get.toNamed(AppRoutes.preview),
                                  child: Container(
                                    width: 60.w,
                                    height: 60.w,
                                    decoration: const ShapeDecoration(
                                      image: DecorationImage(
                                        image: NetworkImage(
                                          "https://placehold.co/60x60",
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                      shape: OvalBorder(),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Sarah Johnson, 28',
                                        style: GoogleFonts.manrope(
                                          color: Colors.white,
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w500,
                                          height: 1.20,
                                        ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        'abcd@gmail.com',
                                        style: GoogleFonts.manrope(
                                          color: const Color(0xFFDFDFDF),
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          height: 1.40,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 24.h),

                          // Menu Items
                          _buildMenuItem(
                            Icons.person_outline,
                            'Edit Profile',
                            onTap: () => Get.toNamed(AppRoutes.editprofile),
                          ),
                          _buildMenuItem(
                            Icons.notifications_none,
                            'Notification',
                            isSwitch: true,
                            onTap: () => Get.toNamed(AppRoutes.notify),
                          ),
                          _buildMenuItem(
                            Icons.block_outlined,
                            'Block',
                            onTap: () => Get.toNamed(AppRoutes.blockeduser),
                          ),
                          _buildMenuItem(Icons.lock_outline, 'Change Password'),
                          _buildMenuItem(Icons.star_outline, 'Subscription'),
                          _buildMenuItem(
                            Icons.help_outline,
                            'Help & Support',
                            onTap: () => Get.toNamed(AppRoutes.helpsupport),
                          ),
                          _buildMenuItem(Icons.privacy_tip_outlined, 'Privacy'),
                          _buildMenuItem(
                            Icons.logout,
                            'Logout',
                            isDestructive: true,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 120.h), // Space for bottom bar
                  ],
                ),
              ),
            ),

            // Bottom Navigation Bar
            Positioned(
              left: 0,
              bottom: 0,
              child: Container(
                width: 375.w,
                height: 108.h,
                decoration: ShapeDecoration(
                  color: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16.r),
                      topRight: Radius.circular(16.r),
                    ),
                  ),
                  shadows: const [
                    BoxShadow(
                      color: Color(0x1EA7A6A5),
                      blurRadius: 22,
                      offset: Offset(0, -8),
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: 55.h,
                        left: 20.w,
                        right: 20.w,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildBottomNavItem(
                            Icons.home_outlined,
                            'Home',
                            false,
                          ),
                          _buildBottomNavItem(
                            Icons.favorite_border,
                            'Likes',
                            false,
                          ),
                          _buildBottomNavItem(
                            Icons.shopping_cart_outlined,
                            'Cart',
                            false,
                          ),
                          _buildBottomNavItem(Icons.person, 'Profile', true),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title, {
    bool isDestructive = false,
    bool isSwitch = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
        margin: EdgeInsets.only(bottom: 12.h),
        decoration: ShapeDecoration(
          color: const Color(0xFF121212),
          shape: RoundedRectangleBorder(
            side: const BorderSide(width: 1, color: Color(0xFF595959)),
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isDestructive
                  ? const Color(0xFFFF4D4F)
                  : const Color(0xFFDFDFDF),
              size: 24.sp,
            ),
            SizedBox(width: 20.w),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.manrope(
                  color: isDestructive
                      ? const Color(0xFFFF4D4F)
                      : const Color(0xFFDFDFDF),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.20,
                ),
              ),
            ),
            if (isSwitch)
              Container(
                width: 40.w,
                height: 24.h,
                decoration: ShapeDecoration(
                  color: const Color(0xFF2196F3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(95.r),
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 2.w,
                      top: 2.h,
                      child: Container(
                        width: 20.w,
                        height: 20.w,
                        decoration: const ShapeDecoration(
                          color: Colors.white,
                          shape: OvalBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else if (!isDestructive)
              Icon(
                Icons.arrow_forward_ios,
                color: const Color(0xFFDFDFDF),
                size: 16.sp,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isActive ? const Color(0xFFDC143C) : const Color(0xFFB2B2B2),
          size: 24.sp,
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: GoogleFonts.manrope(
            color: isActive ? const Color(0xFFDC143C) : const Color(0xFFB2B2B2),
            fontSize: 12.sp,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            height: 1.40,
          ),
        ),
      ],
    );
  }
}
