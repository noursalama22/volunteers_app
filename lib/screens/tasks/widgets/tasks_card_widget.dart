import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/common/values/styles.dart';

import '../../../common/values/colors.dart';
import '../../../common/widgets/custom_button.dart';
import '../../../models/task.dart';

class TasksCard extends StatelessWidget {
  final Task task;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TasksCard({
    super.key,
    required this.task,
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
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.black.withOpacity(0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(task.title, style: AppStyles().font18BlackSemiBold),
          SizedBox(height: 10.h),
          Text(task.description, style: AppStyles().font14GreyRegular),

          Padding(
            padding: EdgeInsets.symmetric(vertical: 20.h),
            child: Divider(height: 1, thickness: 0.5, color: Color(0xFFE2E8F0)),
          ),
          // القسم السفلي: الأزرار
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CustomButton(
                onTap: () {},
                label: 'EDIT',
                icon: Icons.edit,
                bgColor: AppColors.primarySecondaryButtonBg,
                textColor: Colors.white,
              ),
              SizedBox(width: 6.w),
              CustomButton(
                onTap: () {},
                label: 'DELETE',
                icon: Icons.delete,
                bgColor: AppColors.primaryButtonBg,
                textColor: Colors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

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
