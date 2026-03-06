import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/common/values/styles.dart';
import 'package:volnuteer/models/volunteer.dart';

import '../../../common/values/colors.dart';

class AssignCard extends StatelessWidget {
  final Volunteer volunteer;

  const AssignCard({super.key, required this.volunteer});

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
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(21.r),
                  color: Color(0xFFFFEDD5),
                ),
                child: Text(
                  '${volunteer.firstName[0]}${volunteer.lastLame[0]}',
                  style: AppStyles().font18BlackSemiBold.copyWith(
                    color: Color(0xFFEA580C),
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
          buildInfoWidget(
            icon: Icons.place,
            title: 'PLACE',
            description: volunteer.place.title,
          ),

          SizedBox(height: 8.h),
          buildInfoWidget(
            icon: Icons.task,
            title: 'TASK',
            description: volunteer.task.title,
          ),
        ],
      ),
    );
  }
}

Widget buildInfoWidget({
  required IconData icon,
  required String title,
  required String description,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, color: AppColors.primaryLightGrayText),
      SizedBox(width: 6.w),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppStyles().font14GreyRegular.copyWith(
              color: AppColors.primaryGrayText,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            description,
            style: AppStyles().font16BlackMeduim.copyWith(fontSize: 14),
          ),
        ],
      ),
    ],
  );
}
