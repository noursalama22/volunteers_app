import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/values/colors.dart';

class VolunteerStatusContainer extends StatelessWidget {
  const VolunteerStatusContainer({Key? key, this.isActive = true})
    : super(key: key);
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(vertical: 4.h, horizontal: 8.w),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        color: isActive ? AppColors.primaryGreenBg : Colors.grey.shade200,
      ),
      child: Text(
        isActive ? 'Active' : 'disable',
        style: TextStyle(
          color: isActive
              ? AppColors.primaryGreenText
              : AppColors.primaryThirdElementText,
        ),
      ),
    );
  }
}
