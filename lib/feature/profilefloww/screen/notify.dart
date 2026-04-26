import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class NotifyScreen extends StatelessWidget {
  const NotifyScreen({super.key});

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
                    'Notifications',
                    style: GoogleFonts.dmSans(
                      color: const Color(0xFFE4E6ED),
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section Title
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                      child: Text(
                        'Today',
                        style: GoogleFonts.dmSans(
                          color: const Color(0xFFE4E6ED),
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    // Notification List
                    _buildNotificationItem(
                      'New message from Alexandra',
                      'Tap to view the conversation',
                      '53m ago',
                      isUnread: true,
                    ),
                    _buildNotificationItem(
                      'New message from Isabella',
                      'Tap to view the conversation',
                      '53m ago',
                      isUnread: true,
                    ),
                    _buildNotificationItem(
                      'New message from Michael',
                      'Tap to view the conversation',
                      '53m ago',
                      isUnread: true,
                    ),
                    _buildNotificationItem(
                      'New message from James',
                      'Tap to view the conversation',
                      '53m ago',
                      isRead: true,
                    ),
                    _buildNotificationItem(
                      'New message from James',
                      'Tap to view the conversation',
                      '53m ago',
                      isRead: true,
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

  Widget _buildNotificationItem(String title, String subtitle, String time,
      {bool isUnread = false, bool isRead = false}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFF282828),
        border: Border.all(color: const Color(0xFF575757), width: 1.22),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Icon(
            Icons.chat_bubble_outline,
            color: isRead ? const Color(0xFF757575) : Colors.white,
            size: 24.sp,
          ),
          SizedBox(width: 12.w),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.dmSans(
                    color: isRead ? const Color(0xFF757575) : Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  subtitle,
                  style: GoogleFonts.dmSans(
                    color: isRead ? const Color(0xFF757575) : const Color(0xFFE2E2E2),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  time,
                  style: GoogleFonts.dmSans(
                    color: isRead ? const Color(0xFF757575) : const Color(0xFFC2C2C2),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          // Unread Dot
          if (isUnread)
            Container(
              width: 8.w,
              height: 8.w,
              decoration: const BoxDecoration(
                color: Color(0xFF2196F3),
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
