import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/values/styles.dart';

class TaskDistributionChartCard extends StatelessWidget {
  const TaskDistributionChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Task Distribution", style: AppStyles().font18BlackSemiBold),
          const SizedBox(height: 20),

          SizedBox(
            height: 260,
            child: PieChart(
              PieChartData(
                sectionsSpace: 0,
                centerSpaceRadius: 80, // 👈 هذا بخليه Donut
                sections: [
                  PieChartSectionData(
                    value: 40,
                    color: Colors.purple,
                    showTitle: false,
                    radius: 40,
                  ),
                  PieChartSectionData(
                    value: 40,
                    color: Colors.green,
                    showTitle: false,
                    radius: 40,
                  ),
                  PieChartSectionData(
                    value: 20,
                    color: Colors.indigo,
                    showTitle: false,
                    radius: 40,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              _LegendItem(color: Colors.purple, text: "Aid Packages"),
              _LegendItem(color: Colors.green, text: "English Classes"),
              _LegendItem(color: Colors.indigo, text: "Data Entry"),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;

  const _LegendItem({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(fontSize: 12.sp)),
      ],
    );
  }
}
