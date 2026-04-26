import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/global_widget/custom_text.dart';
import 'report.dart';

class MoreDetailsScreen extends StatelessWidget {
  const MoreDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Receiving arguments passed from details.dart
    final Map<String, dynamic> args = Get.arguments ?? {};
    final String name = args['name'] ?? 'Amber Heard';
    final String location = args['location'] ?? 'Dhaka';
    final String image =
        args['image'] ??
        "https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?q=80&w=1887&auto=format&fit=crop";
    final String age = args['age'] ?? '24';
    final int count = args['count'] ?? 6;
    final String height = args['height'] ?? '162 cm';
    final String weight = args['weight'] ?? '60-65 kg';
    final String education = args['education'] ?? 'HSC';
    final String maritalStatus = args['maritalStatus'] ?? 'Divorced';
    final String children = args['children'] ?? '1';

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(0.50, -0.12),
            end: Alignment(0.50, 0.81),
            colors: [Colors.black, Color(0xFF160E0E), Color(0xFF190D0D)],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header Section (Status Bar + Profile Name)
              Container(
                width: double.infinity,
                padding: EdgeInsets.only(top: 50.h, bottom: 10.h),
                child: Column(
                  children: [
                    // Back Button and Name Row
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 18.w),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () => Get.back(),
                            child: Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                              size: 24.sp,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Text(
                            '$name, ',
                            style: TextStyle(
                              color: const Color(0xFFFDF6FF),
                              fontSize: 18.sp,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            age,
                            style: TextStyle(
                              color: const Color(0xFFFDF6FF),
                              fontSize: 18.sp,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Icon(
                            Icons.verified,
                            color: const Color(0xFF2196F3),
                            size: 20.sp,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Image Gallery Section
              Stack(
                children: [
                  Hero(
                    tag: image,
                    child: Container(
                      width: 375.w,
                      height: 400.h,
                      margin: EdgeInsets.symmetric(horizontal: 16.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        image: DecorationImage(
                          image: image.startsWith('http')
                              ? NetworkImage(image)
                              : AssetImage(image) as ImageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(16.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Progress Indicators (Story style)
                            Row(
                              children: List.generate(
                                count,
                                (index) => Expanded(
                                  child: Container(
                                    height: 5.h,
                                    margin: EdgeInsets.symmetric(
                                      horizontal: 4.w,
                                    ),
                                    decoration: BoxDecoration(
                                      color: index == 0
                                          ? const Color(0xFFFDF6FF)
                                          : const Color(0xFF757575),
                                      borderRadius: BorderRadius.circular(3.r),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Overlay Icons
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _buildActionIcon(
                                  Icons.close,
                                  const Color(0xFF757575),
                                ),
                                SizedBox(width: 32.w),
                                _buildActionIcon(
                                  Icons.favorite,
                                  const Color(0xFF757575),
                                ),
                                SizedBox(width: 32.w),
                                _buildActionIcon(
                                  Icons.chat_bubble,
                                  const Color(0xFF757575),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              // Detailed Information
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xE2313131),
                      blurRadius: 14.r,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // All Information Card
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFF111111),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(32.r),
                          topRight: Radius.circular(32.r),
                        ),
                      ),
                      child: Column(
                        children: [
                          _buildSectionTitle(
                            Icons.description_outlined,
                            'All Information',
                          ),
                          _buildInfoRow(Icons.person_outline, name),
                          _buildInfoRow(Icons.height, height),
                          _buildInfoRow(Icons.monitor_weight_outlined, weight),
                          _buildInfoRow(Icons.location_on_outlined, location),
                          _buildInfoRow(Icons.school_outlined, education),

                          const Divider(color: Color(0xFF222222), height: 1),

                          _buildInfoRow(Icons.favorite_outline, maritalStatus),
                          _buildInfoRow(Icons.child_care, children),
                          _buildInfoRow(Icons.smoke_free, 'Light smoker'),
                          _buildInfoRow(Icons.local_bar, 'Social drinker'),
                          _buildInfoRow(
                            Icons.star_outline,
                            'Attractive Profile',
                          ),

                          const Divider(color: Color(0xFF222222), height: 1),

                          // Seeking Tags
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 24.w,
                              vertical: 15.h,
                            ),
                            child: Row(
                              children: [
                                Text(
                                  'Seeking tags ',
                                  style: TextStyle(
                                    color: const Color(0xFFBDBDBD),
                                    fontSize: 14.sp,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8.w,
                                    vertical: 4.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFD2D2),
                                    borderRadius: BorderRadius.circular(4.r),
                                  ),
                                  child: Text(
                                    'Active lifestyle ',
                                    style: TextStyle(
                                      color: const Color(0xFF111111),
                                      fontSize: 10.sp,
                                      fontFamily: 'Poppins',
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: const Color(0xFFBDBDBD),
                                  size: 14.sp,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // About Me
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF111111),
                        border: Border.symmetric(
                          horizontal: BorderSide(
                            color: const Color(0xFFF0D1D1),
                            width: 0.5.w,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'About me',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            'Making mistakes is better than faking perfection.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14.sp,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // First Impression Section
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20.w),
                      color: const Color(0xFF111111),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.bolt,
                                color: Colors.white,
                                size: 24.sp,
                              ),
                              SizedBox(width: 12.w),
                              Text(
                                'Stand out with a First Impression',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            'Send a message before matching to catch their eye. Let them know what made you stop and smile. Hype them up, compliment their vibe Or just make them laugh with your best line.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14.sp,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 20.h),
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDC143C),
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'send message',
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

                    // Footer Buttons
                    _buildFooterLink(
                      'Share $name’s profile',
                      Colors.white,
                      const Color(0xFF171717),
                      onTap: () {},
                    ),
                    _buildFooterLink(
                      'Block $name',
                      Colors.white,
                      const Color(0xFF171717),
                      onTap: () => _showBlockDialog(context, name),
                    ),
                    _buildFooterLink(
                      'Report $name',
                      const Color(0xFFDA0A0A),
                      const Color(0xFF212121),
                      onTap: () => Get.to(() => const ReportScreen(), arguments: {'name': name}),
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showBlockDialog(BuildContext context, String name) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        backgroundColor: Colors.white,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Block $name?',
                style: TextStyle(
                  color: const Color(0xFF111111),
                  fontSize: 20.sp,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Once blocked, they won’t be able to see or contact you.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF111111),
                  fontSize: 14.sp,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 24.h),
              // Block Button
              GestureDetector(
                onTap: () {
                  Get.back();
                  // Add actual block logic here if needed
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDC143C),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Block',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              // Don't Block Button
              GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: const Color(0xFFBDBDBD)),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'don’t block',
                    style: TextStyle(
                      color: const Color(0xFF111111),
                      fontSize: 16.sp,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionIcon(IconData icon, Color bgColor) {
    return Container(
      width: 45.w,
      height: 45.w,
      decoration: BoxDecoration(
        color: bgColor.withOpacity(0.5),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 22.sp),
    );
  }

  Widget _buildSectionTitle(IconData icon, String title) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 20.sp),
          SizedBox(width: 12.w),
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFBDBDBD), size: 18.sp),
          SizedBox(width: 12.w),
          Text(
            text,
            style: TextStyle(
              color: const Color(0xFFBDBDBD),
              fontSize: 14.sp,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLink(
    String text,
    Color textColor,
    Color bgColor, {
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          color: bgColor,
          border: Border(
            top: BorderSide(color: Colors.white.withOpacity(0.1), width: 0.5.w),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontSize: 16.sp,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
