import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/common/values/colors.dart';
import 'package:volnuteer/common/values/styles.dart';
import 'package:volnuteer/screens/dashborad/widgets/information_card.dart';
import 'package:volnuteer/screens/dashborad/widgets/volunteer_status_container.dart';

import '../../../models/volunteer.dart';

class VolunteerInformationCard extends StatelessWidget {
  const VolunteerInformationCard({Key? key, required this.volunteer})
    : super(key: key);
  final Volunteer volunteer;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(bottom: 12.h),
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 16.w,
        vertical: 20.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x000000).withAlpha(5),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.primaryThirdBackground, width: 1),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${volunteer.firstName} ${volunteer.lastLame}',
                style: AppStyles().font18BlackSemiBold.copyWith(
                  fontSize: 16.sp,
                ),
              ),
              VolunteerStatusContainer(isActive: volunteer.isActive),
            ],
          ),
          SizedBox(height: 8.h),
          Divider(height: 1, color: Colors.grey.shade300),
          SizedBox(height: 8.h),
          InformationCard(
            email: volunteer.email,
            place: volunteer.place.title,
            task: volunteer.task.title,
          ),
        ],
      ),
    );
  }
}
