import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/common/values/styles.dart';

import '../../../common/values/colors.dart';

class InformationCardItem extends StatelessWidget {
  const InformationCardItem({Key? key, required this.type, required this.text})
    : super(key: key);
  final String type;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _getIcon(type),
        SizedBox(width: 5.w),
        Text(text, style: AppStyles().font14GreyRegular),
      ],
    );
  }

  Widget _getIcon(String type) {
    IconData iconData;
    switch (type) {
      case 'email':
        iconData = Icons.email;
        break;
      case 'place':
        iconData = Icons.place;
        break;
      case 'task':
        iconData = Icons.assignment;
        break;
      default:
        iconData = Icons.info;
    }
    return Icon(
      iconData,
      size: 18.sp,
      color: AppColors.primaryThirdElementText,
    );
  }
}
