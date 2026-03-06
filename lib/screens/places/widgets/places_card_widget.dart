import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/common/values/styles.dart';
import 'package:volnuteer/models/place.dart';

import '../../../common/values/colors.dart';
import '../../../common/widgets/custom_button.dart';

class PlacesCard extends StatelessWidget {
  final Place place;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  // final Color iconBgColor;
  // final Color iconColor;

  const PlacesCard({
    super.key,
    required this.place,
    required this.onEdit,
    required this.onDelete,
    // this.iconBgColor = const Color(0xFFE8F0FE),
    // this.iconColor = const Color(0xFF4285F4),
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
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: place.iconBg,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: place.icon,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(place.title, style: AppStyles().font18BlackBold),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 16,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          place.address,
                          style: AppStyles().font14GreyRegular,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 20.h),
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
                  bgColor: AppColors.primaryFourthButtonBg,
                  textColor: AppColors.primaryGoldenText,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: CustomButton(
                  onTap: () {},
                  label: 'Delete',
                  icon: Icons.delete,
                  bgColor: AppColors.primaryThirdButtonBg,
                  textColor: AppColors.primaryFifthElementText,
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

/*
/IconData icon;
    Color color;

    switch (place.type.toLowerCase()) {
      case 'school':
        icon = Icons.school; //
        color = const Color(0xFFA855F7); // بنفسجي
        break;
      case 'charity':
        icon = Icons.volunteer_activism; //
        color = const Color(0xFF6366F1); // أزرق بنفسجي
        break;
      default:
        icon = Icons.business;
        color = const Color(0xFF4285F4); // أزرق
    }
 */
// Widget مساعد لبناء الأزرار
// Widget _buildActionButton({
//   required String label,
//   required IconData icon,
//   required Color color,
//   required Color textColor,
//   required VoidCallback onTap,
// }) {
//   return InkWell(
//     onTap: onTap,
//     borderRadius: BorderRadius.circular(12),
//     child: Container(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, size: 18, color: textColor),
//             const SizedBox(width: 8),
//             Text(
//               label,
//               style: TextStyle(
//                 color: textColor,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 16,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
