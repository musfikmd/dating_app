import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/global_widget/custom_text.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final TextEditingController _otherReasonController = TextEditingController();
  String? _selectedReason;

  @override
  void dispose() {
    _otherReasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String name = Get.arguments?['name'] ?? 'Amber Heard';

    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Icon(Icons.arrow_back, color: Colors.white, size: 24.sp),
                  ),
                  SizedBox(width: 24.w),
                  CustomText(
                    text: 'Report $name',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontFamily: 'Poppins',
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16.h),
                    CustomText(
                      text: 'What is the reason for reporting?',
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      fontFamily: 'Poppins',
                    ),
                    SizedBox(height: 24.h),

                    // Inappropriate Behavior
                    _buildSectionTitle('Inappropriate Behavior'),
                    _buildReasonChip('Harassment or bullying'),
                    _buildReasonChip('Sexual harassment or explicit messages'),
                    _buildReasonChip('Threatening or aggressive behavior'),

                    SizedBox(height: 24.h),

                    // Spam & Scams
                    _buildSectionTitle('Spam & Scams'),
                    _buildReasonChip('Asking for money or financial help'),
                    _buildReasonChip('Spam messages'),
                    _buildReasonChip('Suspected scam or fraud'),

                    SizedBox(height: 24.h),

                    // Safety & Boundaries
                    _buildSectionTitle('Safety & Boundaries'),
                    _buildReasonChip('Stalking or repeated unwanted contact'),
                    _buildReasonChip('Sharing private information without consent'),

                    SizedBox(height: 24.h),

                    // Other
                    _buildSectionTitle('Other'),
                    Container(
                      width: double.infinity,
                      height: 100.h,
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFF757575)),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: TextField(
                        controller: _otherReasonController,
                        maxLines: null,
                        style: TextStyle(color: Colors.white, fontSize: 14.sp, fontFamily: 'Inter'),
                        decoration: InputDecoration(
                          hintText: 'Type ...',
                          hintStyle: TextStyle(color: const Color(0xFFBDBDBD), fontSize: 14.sp, fontFamily: 'Inter'),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                    SizedBox(height: 32.h),

                    // Submit Button
                    GestureDetector(
                      onTap: () {
                        // Implement submit logic
                        Get.back();
                        Get.snackbar(
                          'Report Submitted',
                          'Thank you for reporting. We will review it shortly.',
                          backgroundColor: Colors.green,
                          colorText: Colors.white,
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDC143C),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        alignment: Alignment.center,
                        child: CustomText(
                          text: 'Submit',
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                          fontFamily: 'Poppins',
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

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: CustomText(
        text: title,
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.white,
        fontFamily: 'Poppins',
      ),
    );
  }

  Widget _buildReasonChip(String reason) {
    final bool isSelected = _selectedReason == reason;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedReason = reason;
        });
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF666666) : Colors.transparent,
          border: Border.all(
            color: isSelected ? Colors.white : const Color(0xFFBDBDBD),
            width: 1.w,
          ),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: CustomText(
          text: reason,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Colors.white,
          fontFamily: 'Poppins',
        ),
      ),
    );
  }
}
