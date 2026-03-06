import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/screens/dashborad/widgets/dashboard_volunteers_list.dart';
import 'package:volnuteer/screens/dashborad/widgets/task_distribution__chart_card.dart';
import 'package:volnuteer/screens/dashborad/widgets/volunteers_chart_card.dart';

import '../../common/values/colors.dart';
import '../../common/values/styles.dart';
import '../../common/widgets/app_widgets.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dashboard', style: AppStyles().font24BlackBold),
            SizedBox(height: 4.h),
            reusableText(
              'Overview of volunteer activities',
              color: AppColors.primaryThirdElementText,
              fontSize: 14,
              fontWeight: FontWeight.normal,
            ),
            SizedBox(height: 24.h),
            GridView(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                childAspectRatio: 1.25,
              ),

              children: [
                DashBoardStatisticCard(
                  title: 'VOLUNTEERS',
                  count: '3',
                  description: 'Active in the system',
                  icon: Icon(Icons.group, color: Colors.blue),
                  bgIconColor: Color(0xFFEFF6FF),
                ),
                DashBoardStatisticCard(
                  title: 'PLACES',
                  count: '5',
                  description: 'Registered locations',
                  icon: Icon(Icons.place, color: AppColors.primaryElement),
                  bgIconColor: Color(0xFFECFDF5),
                ),
                DashBoardStatisticCard(
                  title: 'TASKS',
                  count: '6',
                  description: 'Across all places',
                  icon: Icon(
                    Icons.assignment,
                    color: AppColors.primarySecondaryButtonBg,
                  ),
                  bgIconColor: Color(0xFFFFFBEB),
                ),
                DashBoardStatisticCard(
                  title: 'ASSIGNED',
                  count: '4',
                  description: 'Currently assigned',
                  icon: Icon(
                    Icons.person_search_rounded,
                    color: Color(0xFFF43F5E),
                  ),
                  bgIconColor: Color(0xFFFFF1F2),
                ),
              ],
            ),
            VolunteersChartCard(),
            SizedBox(height: 24.h),
            TaskDistributionChartCard(),
            SizedBox(height: 24.h),
            DashboardVolunteersList(),
          ],
        ),
      ),
    );
  }
}

class DashBoardStatisticCard extends StatelessWidget {
  const DashBoardStatisticCard({
    super.key,
    required this.title,
    required this.count,
    required this.description,
    required this.icon,
    required this.bgIconColor,
  });
  final String title;
  final String count;
  final String description;
  final Icon icon;
  final Color bgIconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(bottom: 16.h),
      padding: EdgeInsetsDirectional.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  reusableText(
                    title,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryThirdElementText,
                  ),
                  Text(
                    count,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primarySecondaryElementText,
                      fontSize: 24.sp,
                    ),
                  ),
                ],
              ),
              // SizedBox(width: 16.w),
              Container(
                padding: EdgeInsetsDirectional.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: bgIconColor,
                  // borderRadius: BorderRadius.circular(16.r),
                ),
                child: icon,
              ),
            ],
          ),

          SizedBox(height: 8.h),
          reusableText(
            description,
            fontSize: 12,
            fontWeight: FontWeight.normal,
            color: AppColors.primaryThirdElementText,
          ),
        ],
      ),
    );
  }
}
