import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class CustomSocialButton extends StatelessWidget {
  final String text;
  final String iconUrl;
  final VoidCallback onTap;

  const CustomSocialButton({
    super.key,
    required this.text,
    required this.iconUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 327.w,
        padding: EdgeInsets.symmetric(vertical: 8.h),
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            side: const BorderSide(width: 1, color: Color(0xFFCACACA)),
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              iconUrl,
              width: 24.w,
              height: 24.h,
            ),
            SizedBox(width: 13.w),
            CustomText(
              text: text,
              fontSize: 16,
              fontFamily: 'Poppins',
            ),
          ],
        ),
      ),
    );
  }
}
