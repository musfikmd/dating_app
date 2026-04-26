import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/global_widget/custom_text.dart';
import '../../core/global_widget/custom_loading.dart';
import '../../core/global_widget/custom_auth_scaffold.dart';
import 'controler.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Trigger controller initialization if using lazyPut
    Get.find<SplashController>();

    return CustomAuthScaffold(
      showHomeIndicator: false,
      child: Stack(
        children: [
          // Main Logo & Title
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Flower Logo Placeholder
                Container(
                  width: 100.w,
                  height: 100.h,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Center(
                    child: Image.network(
                      "https://placehold.co/100x100/transparent/white?text=Logo",
                      width: 100.w,
                      height: 100.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                const CustomText(
                  text: 'Seeking Forever',
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Outfit',
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                CustomText(
                  text: 'Where Success Meets Beauty',
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.6),
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // Custom Rotating Dots Loading Indicator
          Positioned(
            bottom: 120.h,
            left: 0,
            right: 0,
            child: const Center(
              child: CustomLoading(
                size: 35,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
