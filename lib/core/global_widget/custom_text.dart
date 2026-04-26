import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final TextAlign textAlign;
  final String? fontFamily;
  final double? lineHeight;
  final int? maxLines;
  final TextOverflow? overflow;

  const CustomText({
    super.key,
    required this.text,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w400,
    this.color = Colors.white,
    this.textAlign = TextAlign.start,
    this.fontFamily,
    this.lineHeight,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle style;

    if (fontFamily == 'Poppins') {
      style = GoogleFonts.poppins(
        fontSize: fontSize.sp,
        fontWeight: fontWeight,
        color: color,
        height: lineHeight,
      );
    } else if (fontFamily == 'Segoe UI' || fontFamily == null) {
      // Use Outfit as a premium replacement for Segoe UI if not on Windows
      style = GoogleFonts.outfit(
        fontSize: fontSize.sp,
        fontWeight: fontWeight,
        color: color,
        height: lineHeight,
      );
    } else {
      style = GoogleFonts.getFont(
        fontFamily!,
        fontSize: fontSize.sp,
        fontWeight: fontWeight,
        color: color,
        height: lineHeight,
      );
    }

    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: style,
    );
  }
}
