import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/common/values/styles.dart';
import 'package:volnuteer/common/widgets/custom_button.dart';

import '../../screens/application/widgets/application_widgets.dart';
import '../values/colors.dart';

Widget reusableText(
  String text, {
  Color color = AppColors.primaryText,
  int fontSize = 16,
  FontWeight fontWeight = FontWeight.bold,
}) {
  return Text(
    text,
    style: TextStyle(
      color: color,
      fontWeight: fontWeight,
      fontSize: fontSize.sp,
    ),
  );
}

AppBar buildAppBar(AdvancedDrawerController controller) {
  return AppBar(
    backgroundColor: Colors.white,
    leading: IconButton(
      onPressed: () {
        controller.showDrawer();
        // showMenu();
      },
      icon: Icon(Icons.menu),
    ),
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
  );
}

Widget buildSearchBar({
  required String hintText,
  // required TextEditingController controller,
  required Function(String value) onChange,
}) {
  return Container(
    padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w, vertical: 4.h),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8.r),
      border: Border.all(color: Color(0xFFD1D5DB)),
    ),
    child: Row(
      children: [
        Icon(Icons.search, color: Color(0xFF9CA3AF)),
        SizedBox(width: 10.w),
        Expanded(
          child: TextField(
            //   controller: controller,
            onChanged: (value) => onChange(value),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hintText,
              hintStyle: AppStyles().font14GreyRegular.copyWith(
                color: Color(0xFF6B7280),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget buildTitleOfScreen({required String title, required Function() onTap}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(title, style: AppStyles().font24BlackBold),
      CustomButton(onTap: onTap),
    ],
  );
}
