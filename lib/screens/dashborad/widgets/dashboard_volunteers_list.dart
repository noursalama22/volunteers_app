import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/common/values/colors.dart';
import 'package:volnuteer/common/values/styles.dart';
import 'package:volnuteer/screens/dashborad/widgets/volunteer_information_card.dart';

import '../../../models/volunteer.dart';

class DashboardVolunteersList extends StatefulWidget {
  const DashboardVolunteersList({Key? key}) : super(key: key);

  @override
  State<DashboardVolunteersList> createState() =>
      _DashboardVolunteersListState();
}

class _DashboardVolunteersListState extends State<DashboardVolunteersList> {
  List volunteersList = volunteers;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Latest Volunteers', style: AppStyles().font18BlackSemiBold),
            TextButton(
              onPressed: () {
                // TODO:COMPLETE
              },
              child: Text(
                'View All',
                style: TextStyle(
                  color: AppColors.primaryBlue1Text,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return VolunteerInformationCard(volunteer: volunteersList[index]);
          },
        ),
        // VolunteerInformationCard(),
      ],
    );
  }
}
