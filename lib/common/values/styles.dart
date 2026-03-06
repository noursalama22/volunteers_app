import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/common/values/colors.dart';

class AppStyles {
  TextStyle bottomNavBarItemStyle = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 10.sp,
    color: AppColors.primaryThirdElementText,
  );
  // عنوان رئيسي
  TextStyle font18BlackSemiBold = TextStyle(
    fontSize: 18,
    color: Color(0xFF1E293B),
    fontWeight: FontWeight.w600,
  );
  TextStyle font16BlackMeduim = TextStyle(
    fontSize: 16,
    color: AppColors.primaryMenuElementText,
    fontWeight: FontWeight.w500,
  );
  TextStyle font20BlackBold = TextStyle(
    fontSize: 20,
    color: AppColors.primaryMenuElementText,
    fontWeight: FontWeight.w700,
  );
  TextStyle font14GreyRegular = TextStyle(
    fontSize: 14,
    // height: 20,
    color: AppColors.primaryGrayText,
    fontWeight: FontWeight.normal,
  );
  TextStyle font24BlackBold = TextStyle(
    fontSize: 24,
    color: Color(0xFF1F2937),
    fontWeight: FontWeight.bold,
  );
  TextStyle font18BlackBold = TextStyle(
    fontSize: 18,
    color: Color(0xFF111827),
    fontWeight: FontWeight.bold,
  );
}
