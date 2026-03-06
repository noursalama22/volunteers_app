import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/screens/dashborad/widgets/information_card_item.dart';

class InformationCard extends StatelessWidget {
  const InformationCard({
    Key? key,
    required this.email,
    required this.place,
    required this.task,
  }) : super(key: key);
  final String email;
  final String place;
  final String task;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InformationCardItem(text: email, type: 'email'),
        SizedBox(height: 8.h),
        InformationCardItem(text: place, type: 'place'),
        SizedBox(height: 8.h),

        InformationCardItem(text: task, type: 'task'),
      ],
    );
  }
}
