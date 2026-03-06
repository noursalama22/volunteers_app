import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../values/colors.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  final String label;
  final Color bgColor;
  final IconData icon;
  final Color textColor;
  const CustomButton({
    super.key,
    required this.onTap,
    this.label = 'Add',
    this.bgColor = AppColors.primaryElement,
    this.icon = Icons.add,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: 36.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min, // ليأخذ الزر حجم محتواه فقط
          children: [
            Icon(icon, color: textColor),
            SizedBox(width: 4.w),
            Text(
              label,
              style: TextStyle(
                color: textColor,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
