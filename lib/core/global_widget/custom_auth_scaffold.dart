import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class CustomAuthScaffold extends StatelessWidget {
  final Widget child;
  final bool showHomeIndicator;

  const CustomAuthScaffold({
    super.key,
    required this.child,
    this.showHomeIndicator = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: 375.w,
        height: 812.h,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(0.50, -0.12),
            end: Alignment(0.50, 0.81),
            colors: [Colors.black, Color(0xFF160E0E), Color(0xFF190D0D)],
          ),
        ),
        child: Stack(
          children: [
            // Status Bar Row

            // Content
            child,

            // Home Indicator
          ],
        ),
      ),
    );
  }
}
