import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/common/values/styles.dart';
import 'package:volnuteer/models/volunteer.dart';

import '../../../common/values/colors.dart';
import '../../../common/widgets/custom_button.dart';

class VolunteerCard extends StatelessWidget {
  final Volunteer volunteer;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const VolunteerCard({
    super.key,
    required this.volunteer,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(bottom: 16.h),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                alignment: Alignment.center,
                width: 42.w,
                height: 42.h,
                // padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(21.r),
                  color: Color(0xFFFCE7F3),
                ),
                child: Text(
                  '${volunteer.firstName[0]}${volunteer.lastLame[0]}',
                  style: AppStyles().font18BlackSemiBold.copyWith(
                    color: AppColors.primaryPinkText,
                  ),
                ),
              ),

              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${volunteer.firstName} ${volunteer.lastLame}',
                      style: AppStyles().font16BlackMeduim.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'Volunteer',
                      style: AppStyles().font14GreyRegular.copyWith(
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.email, color: AppColors.primaryLightGrayText),
              SizedBox(width: 6.w),
              Text(
                volunteer.email,
                style: AppStyles().font14GreyRegular.copyWith(
                  color: AppColors.primaryLightGrayText,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.phone, color: AppColors.primaryLightGrayText),
              SizedBox(width: 6.w),
              Text(
                volunteer.phoneNumber,
                style: AppStyles().font14GreyRegular.copyWith(
                  color: AppColors.primaryLightGrayText,
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: Divider(height: 1, thickness: 0.5, color: Color(0xFFE2E8F0)),
          ),

          // القسم السفلي: الأزرار
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  onTap: () {},
                  label: 'Edit',
                  icon: Icons.edit,
                  bgColor: AppColors.primarySecondaryButtonBg,
                  textColor: Colors.white,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: CustomButton(
                  onTap: () {},
                  label: 'Delete',
                  icon: Icons.delete,
                  bgColor: AppColors.primaryButtonBg,
                  textColor: Colors.white,
                ),
              ),
              // Expanded(
              //   child: _buildActionButton(
              //     label: 'Edit',
              //     icon: Icons.edit,
              //     color: const Color(0xFFFEF9C3), // أصفر فاتح
              //     textColor: const Color(0xFF854D0E), // بني/ذهبي غامق
              //     onTap: onEdit,
              //   ),
              // ),
              // const SizedBox(width: 12),
              // Expanded(
              //   child: _buildActionButton(
              //     label: 'Delete',
              //     icon: Icons.delete,
              //     color: const Color(0xFFFEE2E2), // أحمر فاتح
              //     textColor: const Color(0xFF991B1B), // أحمر غامق
              //     onTap: onDelete,
              //   ),
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
