import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/common/values/styles.dart';
import 'package:volnuteer/common/widgets/app_widgets.dart';

import '../../common/values/colors.dart';
import '../application/widgets/application_widgets.dart';

class AddNewPlaceScreen extends StatefulWidget {
  const AddNewPlaceScreen({Key? key}) : super(key: key);

  @override
  State<AddNewPlaceScreen> createState() => _AddNewPlaceScreenState();
}

class _AddNewPlaceScreenState extends State<AddNewPlaceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: reusableText(
          'Volunteer Management',
          fontWeight: FontWeight.w600,
          color: AppColors.primarySecondaryElementText,
          fontSize: 18,
        ),
        actions: [profileIcon()],
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1), // ارتفاع الخط
          child: Container(
            color: Color(0xFFE2E8F0), // اللون المطلوب
            height: 1, // سماكة الخط
          ),
        ),
      ),
      backgroundColor: AppColors.primaryBackground,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.normal,
                  ), // الستايل العام للنص
                  children: [
                    const TextSpan(
                      text: "Home > Places > ",
                      style: TextStyle(
                        color: Colors.grey,
                      ), // اللون الرمادي للأجزاء السابقة
                    ),
                    const TextSpan(
                      text: "Add New",
                      style: TextStyle(
                        color: Color(
                          0xFF1E293B,
                        ), // اللون الأسود/الكحلي الغامق للعنوان الحالي
                        fontWeight: FontWeight.bold, // جعلها عريضة قليلاً لتبرز
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Add New Place',
                style: AppStyles().font18BlackSemiBold.copyWith(
                  fontSize: 20.sp,
                ),
              ),
              Container(
                margin: EdgeInsetsDirectional.symmetric(vertical: 16),
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 24.w,
                  vertical: 32.h,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(color: Colors.black.withOpacity(0)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Name',
                      style: AppStyles().font16BlackMeduim.copyWith(
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      decoration: BoxDecoration(color: Colors.white),
                      child: TextField(
                        maxLines: 2,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsetsDirectional.symmetric(
                            horizontal: 16.w,
                            vertical: 14.h,
                          ),
                          hintText: 'Enter place name (e.g., Hope Center)',
                          hintStyle: AppStyles().font14GreyRegular.copyWith(
                            fontSize: 16.sp,
                            color: Color(0xFF9CA3AF),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      'Location',
                      style: AppStyles().font16BlackMeduim.copyWith(
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      decoration: BoxDecoration(color: Colors.white),
                      child: TextField(
                        maxLines: 1,
                        decoration: InputDecoration(
                          suffixIcon: Icon(Icons.place),
                          suffixIconColor: Color(0xFF9CA3AF),
                          contentPadding: EdgeInsetsDirectional.symmetric(
                            horizontal: 16.w,
                            vertical: 14.h,
                          ),
                          hintText: 'Enter full address or district',
                          hintStyle: AppStyles().font14GreyRegular.copyWith(
                            fontSize: 16.sp,
                            color: Color(0xFF9CA3AF),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      'Location',
                      style: AppStyles().font16BlackMeduim.copyWith(
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      height: 98.h,
                      decoration: BoxDecoration(color: Colors.white),
                      child: TextField(
                        maxLines: 2,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsetsDirectional.symmetric(
                            horizontal: 16.w,
                            vertical: 14.h,
                          ),
                          hintText: 'Any additional details...',
                          hintStyle: AppStyles().font14GreyRegular.copyWith(
                            fontSize: 16.sp,
                            color: Color(0xFF9CA3AF),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
