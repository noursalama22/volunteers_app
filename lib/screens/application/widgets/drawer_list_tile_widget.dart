import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/values/colors.dart';
import '../../../common/values/styles.dart';

class DrawerListTile extends StatelessWidget {
  const DrawerListTile({
    Key? key,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);
  // final int index;
  final void Function() onTap;
  final String title;
  final IconData icon;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsetsDirectional.symmetric(
        vertical: 6.h,
        horizontal: 12.w,
      ),
      leading: Icon(
        icon,
        color: isSelected
            ? AppColors.primaryElement
            : AppColors.primaryMenuElementText,
      ),
      title: Text(
        title,
        style: isSelected
            ? AppStyles().font16BlackMeduim.copyWith(
                color: AppColors.primaryElement,
              )
            : AppStyles().font16BlackMeduim,
      ),
      selectedColor: AppColors.primaryElement,
      onTap: () => onTap(),
      //     () {
      //   setState(() =>  = 0);
      //   _advancedDrawerController.hideDrawer();
      // },
    );
  }
}
