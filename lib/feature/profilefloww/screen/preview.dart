import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      body: SafeArea(
        child: Stack(
          children: [
            // Scrollable Content
            Positioned.fill(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    SizedBox(height: 60.h), // Space for header
                    
                    // Profile Image Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Stack(
                        children: [
                          Container(
                            width: 335.w,
                            height: 516.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              image: const DecorationImage(
                                image: NetworkImage("https://placehold.co/335x516"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          // Top Progress Bars
                          Positioned(
                            top: 12.h,
                            left: 12.w,
                            right: 12.w,
                            child: Row(
                              children: List.generate(6, (index) => Expanded(
                                child: Container(
                                  height: 3.h,
                                  margin: EdgeInsets.symmetric(horizontal: 2.w),
                                  decoration: BoxDecoration(
                                    color: index == 0 ? Colors.white : Colors.white.withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(2.r),
                                  ),
                                ),
                              )),
                            ),
                          ),
                          // Bottom Info Overlay
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.all(12.w),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.r)),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withOpacity(0.8),
                                  ],
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Amber Heard',
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    'Never Give Up',
                                    style: GoogleFonts.poppins(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: 20.h),
                    
                    // All Information Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF212121),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          children: [
                            _buildInfoTile(Icons.info_outline, 'All Information', isHeader: true),
                            _buildInfoTile(Icons.person_outline, 'Amber Heard'),
                            _buildInfoTile(Icons.height, '162 cm'),
                            _buildInfoTile(Icons.monitor_weight_outlined, '160-165 kg'),
                            _buildInfoTile(Icons.location_on_outlined, 'Dhaka'),
                            _buildInfoTile(Icons.school_outlined, 'HSC'),
                            const Divider(color: Color(0xFF333333), height: 1),
                            _buildInfoTile(Icons.favorite_outline, 'Divorced'),
                            _buildInfoTile(Icons.child_care, '1'),
                            _buildInfoTile(Icons.smoke_free, 'Light smoker'),
                            _buildInfoTile(Icons.local_bar_outlined, 'Social drinker'),
                            _buildInfoTile(Icons.church_outlined, 'Christian'),
                            _buildInfoTile(Icons.face_outlined, 'Attractive Profile'),
                          ],
                        ),
                      ),
                    ),
                    
                    SizedBox(height: 16.h),
                    
                    // Seeking Tags Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFF212121),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          children: [
                            Text(
                              'Seeking tags',
                              style: GoogleFonts.poppins(
                                color: const Color(0xFFBDBDBD),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFD2D2),
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Text(
                                'Active lifestyle',
                                style: GoogleFonts.poppins(
                                  color: const Color(0xFF212121),
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14.sp),
                          ],
                        ),
                      ),
                    ),
                    
                    SizedBox(height: 16.h),
                    
                    // About Me Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFF212121),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'About me',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'Making mistakes is better than faking perfection.',
                              style: GoogleFonts.poppins(
                                color: const Color(0xFFBDBDBD),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    SizedBox(height: 120.h), // Space for bottom bar
                  ],
                ),
              ),
            ),
            
            // Fixed Header
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                color: const Color(0xFF111111),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Get.back(),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Amber Heard',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.edit_note, color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
            
            // Bottom Navigation Bar
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 80.h,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildBottomNavItem(Icons.home_outlined, 'Home', false),
                    _buildBottomNavItem(Icons.favorite_border, 'Likes', false),
                    _buildBottomNavItem(Icons.shopping_cart_outlined, 'Cart', false),
                    _buildBottomNavItem(Icons.person, 'Profile', true),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String text, {bool isHeader = false}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 20.sp),
          SizedBox(width: 12.w),
          Text(
            text,
            style: GoogleFonts.poppins(
              color: isHeader ? Colors.white : const Color(0xFFBDBDBD),
              fontSize: isHeader ? 16.sp : 14.sp,
              fontWeight: isHeader ? FontWeight.w500 : FontWeight.w400,
            ),
          ),
        ],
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
          ),
        ),
      ],
    );
  }
}
