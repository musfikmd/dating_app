import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/global_widget/custom_text.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  double _age = 18.0;
  double _distance = 50.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Icon(Icons.arrow_back, color: Colors.white, size: 24.sp),
                      ),
                      SizedBox(width: 24.w),
                      CustomText(
                        text: 'Filter',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        fontFamily: 'Poppins',
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _age = 18.0;
                        _distance = 50.0;
                      });
                    },
                    child: CustomText(
                      text: 'Reset',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFFDC143C),
                      fontFamily: 'Segoe UI',
                    ),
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
                    SizedBox(height: 24.h),
                    // Age Range
                    _buildRangeSection(
                      title: 'Age Range',
                      valueText: '${_age.round()}',
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: Slider(
                          value: _age,
                          min: 18,
                          max: 90,
                          activeColor: const Color(0xFFDC143C),
                          inactiveColor: const Color(0xFFBDBDBD),
                          onChanged: (value) {
                            setState(() {
                              _age = value;
                            });
                          },
                        ),
                      ),
                    ),
                    
                    const Divider(color: Color(0xFF757575), height: 1),
                    SizedBox(height: 16.h),

                    // Distance
                    _buildRangeSection(
                      title: 'Distance',
                      icon: Icons.location_on_outlined,
                      valueText: 'Up to ${_distance.round()} miles',
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: Slider(
                          value: _distance,
                          min: 0,
                          max: 100,
                          activeColor: const Color(0xFFDC143C),
                          inactiveColor: const Color(0xFFBDBDBD),
                          onChanged: (value) {
                            setState(() {
                              _distance = value;
                            });
                          },
                        ),
                      ),
                    ),

                    SizedBox(height: 32.h),
                    CustomText(
                      text: 'Life Style',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      fontFamily: 'Poppins',
                    ),
                    SizedBox(height: 16.h),

                    // Lifestyle Options
                    _buildLifestyleTile(Icons.smoking_rooms_outlined, 'Smoking', 'Never'),
                    _buildLifestyleTile(Icons.local_bar_outlined, 'Drink', 'Social drinker'),
                    _buildLifestyleTile(Icons.favorite_outline, 'Relationship', 'Divorced'),
                  ],
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }

  Widget _buildRangeSection({
    required String title,
    IconData? icon,
    required String valueText,
    required Widget child,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                if (icon != null) ...[
                  Icon(icon, color: const Color(0xFFDC143C), size: 20.sp),
                  SizedBox(width: 12.w),
                ],
                CustomText(
                  text: title,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  fontFamily: 'Poppins',
                ),
              ],
            ),
            CustomText(
              text: valueText,
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.white,
              fontFamily: 'Poppins',
            ),
          ],
        ),
        SizedBox(
          width: double.infinity,
          child: SliderTheme(
            data: SliderThemeData(
              trackHeight: 8.h,
              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 10.r),
              overlayShape: RoundSliderOverlayShape(overlayRadius: 20.r),
            ),
            child: child,
          ),
        ),
        SizedBox(height: 16.h),
      ],
    );
  }

  Widget _buildLifestyleTile(IconData icon, String title, String value) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFF282828),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white, size: 24.sp),
              SizedBox(width: 16.w),
              CustomText(
                text: title,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.white,
                fontFamily: 'Poppins',
              ),
            ],
          ),
          Row(
            children: [
              CustomText(
                text: value,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.white,
                fontFamily: 'Poppins',
              ),
              SizedBox(width: 8.w),
              Icon(Icons.keyboard_arrow_down, color: const Color(0xFF757575), size: 16.sp),
            ],
          ),
        ],
      ),
    );
  }
}
