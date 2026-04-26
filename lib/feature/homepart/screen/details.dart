import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../../core/route/app_route.dart';
import '../../../core/utility/imagePath.dart';
import '../controler/home_controller.dart';
import 'moredetails.dart';
import 'filter.dart';
import 'report.dart';

class DateListScreen extends StatelessWidget {
  const DateListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      body: SafeArea(
        child: Column(
          children: [
            // Header: Status Bar & Search
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: Column(
                children: [
                  SizedBox(height: 16.h),
                  // Search Bar
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 40.h,
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          decoration: BoxDecoration(
                            color: const Color(0xFF121212),
                            border: Border.all(color: const Color(0xFF595959)),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.search,
                                color: const Color(0xFF595959),
                                size: 20.sp,
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: TextField(
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16.sp,
                                    fontFamily: 'Rubik',
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Search products, strains…',
                                    hintStyle: TextStyle(
                                      color: const Color(0xFFDFDFDF),
                                      fontSize: 16.sp,
                                      fontFamily: 'Rubik',
                                    ),
                                    border: InputBorder.none,
                                    isDense: true,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      GestureDetector(
                        onTap: () => Get.to(() => const FilterScreen()),
                        child: Container(
                          height: 40.h,
                          width: 40.h,
                          padding: EdgeInsets.all(8.r),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4E4E4E),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Icon(
                            Icons.tune,
                            color: Colors.white,
                            size: 24.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Tab Bar (Nearest, Recently Active)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  Column(
                    children: [
                      CustomText(
                        text: 'Nearest',
                        fontSize: 16,
                        color: const Color(0xFFDC143C),
                        fontFamily: 'Segoe UI',
                      ),
                      SizedBox(height: 4.h),
                      Container(
                        width: 60.w,
                        height: 2.h,
                        color: const Color(0xFFDC143C),
                      ),
                    ],
                  ),
                  SizedBox(width: 32.w),
                  CustomText(
                    text: 'Recently Active',
                    fontSize: 16,
                    color: const Color(0xFF99A1AF),
                    fontFamily: 'Segoe UI',
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Profile Grid
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: GridView.builder(
                  itemCount: 6,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 162 / 279,
                    crossAxisSpacing: 12.w,
                    mainAxisSpacing: 12.h,
                  ),
                  itemBuilder: (context, index) {
                    return ProfileCard(index: index);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final int index;
  const ProfileCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    final names = ['Jenny', 'Lamia', 'Jenny', 'Jenny', 'Jenny', 'Jenny'];
    final locations = [
      'Naver Give up',
      'Chittagong',
      'Dhaka',
      'Dhaka',
      'Dhaka',
      'Dhaka',
    ];
    final counts = ['6', '8', '14', '10', '12', '9'];
    final ages = ['24', '22', '25', '23', '26', '21'];
    final heights = [
      '162 cm',
      '158 cm',
      '165 cm',
      '160 cm',
      '170 cm',
      '163 cm',
    ];
    final weights = [
      '60-65 kg',
      '50-55 kg',
      '65-70 kg',
      '55-60 kg',
      '70-75 kg',
      '58-62 kg',
    ];
    final educations = ['HSC', 'BSc in CSE', 'MSc', 'BBA', 'Doctor', 'Honors'];
    final maritalStatuses = [
      'Divorced',
      'Single',
      'Married',
      'Single',
      'Widowed',
      'Single',
    ];
    final childrenCounts = ['1', '0', '2', '0', '1', '0'];
    final images = [
      ImagePath.profile1,
      ImagePath.profile2,
      ImagePath.profile3,
      ImagePath.profile4,
      ImagePath.profile5,
      ImagePath.profile6,
    ];

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF2A3441),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                Get.to(
                  () => const MoreDetailsScreen(),
                  arguments: {
                    'name': names[index % names.length],
                    'location': locations[index % locations.length],
                    'image': images[index % images.length],
                    'age': ages[index % ages.length],
                    'count': int.parse(counts[index % counts.length]),
                    'height': heights[index % heights.length],
                    'weight': weights[index % weights.length],
                    'education': educations[index % educations.length],
                    'maritalStatus':
                        maritalStatuses[index % maritalStatuses.length],
                    'children': childrenCounts[index % childrenCounts.length],
                  },
                );
              },
              child: Stack(
                children: [
                  // Profile Image
                  Positioned.fill(
                    child: Hero(
                      tag: images[index % images.length],
                      child: Image.asset(
                        images[index % images.length],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  // Gradient Overlay
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.8),
                            Colors.black.withOpacity(0.3),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Info
                  Positioned(
                    bottom: 8.h,
                    left: 8.w,
                    right: 8.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: names[index % names.length],
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          fontFamily: 'Segoe UI',
                        ),
                        CustomText(
                          text: locations[index % locations.length],
                          fontSize: 14,
                          color: const Color(0xFFD1D5DC),
                          fontFamily: 'Segoe UI',
                        ),
                      ],
                    ),
                  ),
                  // Photo Count Badge
                  Positioned(
                    top: 8.h,
                    left: 8.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.white,
                            size: 12.sp,
                          ),
                          SizedBox(width: 4.w),
                          CustomText(
                            text: counts[index % counts.length],
                            fontSize: 12,
                            color: Colors.white,
                            fontFamily: 'Segoe UI',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Actions
          Container(
            padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  Icons.chat_bubble_outline,
                  color: const Color(0xFF99A1AF),
                  size: 20.sp,
                ),
                Obx(
                  () => GestureDetector(
                    onTap: () => controller.toggleFavorite(index),
                    child: Icon(
                      controller.isFavorite(index)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: controller.isFavorite(index)
                          ? const Color(0xFFDC143C)
                          : const Color(0xFF99A1AF),
                      size: 20.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 108.h,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0x1EA7A6A5),
            blurRadius: 22,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 18.h, left: 20.w, right: 20.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home, 'Home', true),
                _buildNavItem(Icons.favorite_border, 'Likes', false),
                _buildNavItem(Icons.chat_bubble_outline, 'Message', false),
                GestureDetector(
                  onTap: () => Get.toNamed(AppRoutes.fulprofile),
                  child: _buildNavItem(Icons.person_outline, 'Profile', false),
                ),
              ],
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isActive ? const Color(0xFFDC143C) : const Color(0xFF99A1AF),
          size: 24.sp,
        ),
        SizedBox(height: 4.h),
        CustomText(
          text: label,
          fontSize: 12,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
          color: isActive ? const Color(0xFFDC143C) : const Color(0xFF99A1AF),
          fontFamily: 'Poppins',
        ),
      ],
    );
  }
}
