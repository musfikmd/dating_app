// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import '../../../core/global_widget/custom_text.dart';
// import '../../../core/global_widget/custom_button.dart';
// import '../controler/profile_type_controller.dart';

// class ProfileTypeScreen extends StatelessWidget {
//   const ProfileTypeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(ProfileTypeController());

//     return Scaffold(
//       backgroundColor: const Color(0xFF111111),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20.w),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(height: 14.h),
//                 // Custom Status Bar
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     CustomText(
//                       text: '9:41',
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       fontFamily: 'Poppins',
//                       color: const Color(0xFFF3F3F3),
//                     ),
//                     Row(
//                       children: [
//                         Icon(Icons.signal_cellular_alt, color: Colors.white, size: 16.sp),
//                         SizedBox(width: 4.w),
//                         Icon(Icons.wifi, color: Colors.white, size: 16.sp),
//                         SizedBox(width: 4.w),
//                         Icon(Icons.battery_full, color: Colors.white, size: 16.sp),
//                       ],
//                     ),
//                   ],
//                 ),
                
//                 SizedBox(height: 10.h),
//                 // Back Button
//                 IconButton(
//                   onPressed: () => Get.back(),
//                   icon: const Icon(Icons.arrow_back, color: Colors.white),
//                   padding: EdgeInsets.zero,
//                   constraints: const BoxConstraints(),
//                 ),

//                 SizedBox(height: 20.h),

//                 // Header Section
//                 Center(
//                   child: Column(
//                     children: [
//                       const CustomText(
//                         text: 'Seeking Forever',
//                         fontSize: 24,
//                         fontWeight: FontWeight.w500,
//                         fontFamily: 'Poppins',
//                         textAlign: TextAlign.center,
//                         color: Color(0xFFF3F3F3),
//                       ),
//                       SizedBox(height: 16.h),
//                       const CustomText(
//                         text: 'Profile Setup',
//                         fontSize: 14,
//                         fontWeight: FontWeight.w400,
//                         fontFamily: 'Poppins',
//                         color: Color(0xFFDC143C),
//                         textAlign: TextAlign.center,
//                       ),
//                     ],
//                   ),
//                 ),

//                 SizedBox(height: 40.h),

//                 // Progress Bar
//                 Stack(
//                   children: [
//                     Container(
//                       width: double.infinity,
//                       height: 8.h,
//                       decoration: BoxDecoration(
//                         color: const Color(0xFFFFD6D6),
//                         borderRadius: BorderRadius.circular(100),
//                       ),
//                     ),
//                     Container(
//                       width: 76.w, // Progress from design
//                       height: 8.h,
//                       decoration: BoxDecoration(
//                         color: const Color(0xFFDC143C),
//                         borderRadius: BorderRadius.circular(100),
//                       ),
//                     ),
//                   ],
//                 ),

//                 SizedBox(height: 32.h),

//                 // Title Section
//                 const Center(
//                   child: CustomText(
//                     text: 'Choose Your Profile',
//                     fontSize: 30,
//                     fontWeight: FontWeight.w700,
//                     fontFamily: 'Segoe UI',
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//                 SizedBox(height: 8.h),
//                 const Center(
//                   child: CustomText(
//                     text: 'Select the profile type that best describes you',
//                     fontSize: 16,
//                     fontWeight: FontWeight.w400,
//                     fontFamily: 'Segoe UI',
//                     color: Color(0xFFA0A0A0),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),

//                 SizedBox(height: 32.h),

//                 // Profile Cards
//                 Obx(() => _buildProfileCard(
//                       controller: controller,
//                       type: 'Attractive',
//                       title: 'Attractive Profile',
//                       subtitle: 'For those seeking successful, accomplished partners',
//                       icon: Icons.favorite_border,
//                       features: [
//                         'Free profile creation',
//                         'Browse Successful profiles',
//                         'Low-cost messaging subscription',
//                       ],
//                     )),
//                 SizedBox(height: 20.h),
//                 Obx(() => _buildProfileCard(
//                       controller: controller,
//                       type: 'Successful',
//                       title: 'Successful Profile',
//                       subtitle: 'For accomplished professionals seeking meaningful connections',
//                       icon: Icons.workspace_premium,
//                       features: [
//                         'Premium membership required',
//                         'Browse Attractive profiles',
//                         'Priority support & verification',
//                       ],
//                     )),

//                 SizedBox(height: 48.h),

//                 // Continue Button
//                 Center(
//                   child: CustomButton(
//                     text: 'Continue',
//                     onTap: () {},
//                     width: 335.w,
//                     color: const Color(0xFFD5143A),
//                     textColor: const Color(0xFFF3F3F3),
//                   ),
//                 ),

//                 SizedBox(height: 20.h),
                
//                 // Home Indicator
//                 Center(
//                   child: Container(
//                     width: 134.w,
//                     height: 5.h,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(100),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20.h),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildProfileCard({
//     required ProfileTypeController controller,
//     required String type,
//     required String title,
//     required String subtitle,
//     required IconData icon,
//     required List<String> features,
//   }) {
//     bool isSelected = controller.selectedType.value == type;

//     return GestureDetector(
//       onTap: () => controller.selectType(type),
//       child: Container(
//         width: double.infinity,
//         padding: EdgeInsets.all(16.w),
//         decoration: BoxDecoration(
//           color: const Color(0xFF1A1A1A),
//           borderRadius: BorderRadius.circular(24.r),
//           border: Border.all(
//             color: isSelected ? const Color(0xFFDC143C) : const Color(0xFF595959),
//             width: 1,
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Icon(icon, color: const Color(0xFFDC143C), size: 28.sp),
//                 SizedBox(width: 12.w),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       CustomText(
//                         text: title,
//                         fontSize: 20,
//                         fontWeight: FontWeight.w600,
//                         fontFamily: 'Segoe UI',
//                       ),
//                       SizedBox(height: 4.h),
//                       CustomText(
//                         text: subtitle,
//                         fontSize: 14,
//                         fontWeight: FontWeight.w400,
//                         fontFamily: 'Segoe UI',
//                         color: const Color(0xFFA0A0A0),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Container(
//                   width: 20.w,
//                   height: 20.h,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: isSelected ? const Color(0xFFFF0000) : Colors.transparent,
//                     border: Border.all(color: Colors.white, width: 1),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16.h),
//             const Divider(color: Color(0xFF595959), thickness: 1),
//             SizedBox(height: 16.h),
//             ...features.map((feature) => Padding(
//                   padding: EdgeInsets.only(bottom: 4.h),
//                   child: Row(
//                     children: [
//                       Icon(Icons.check, color: const Color(0xFFDC143C), size: 16.sp),
//                       SizedBox(width: 8.w),
//                       CustomText(
//                         text: feature,
//                         fontSize: 14,
//                         fontWeight: FontWeight.w400,
//                         fontFamily: 'Segoe UI',
//                         color: const Color(0xFFA0A0A0),
//                       ),
//                     ],
//                   ),
//                 )),
//           ],
//         ),
//       ),
//     );
//   }
// }
