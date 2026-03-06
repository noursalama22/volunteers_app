import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VolunteersChartCard extends StatelessWidget {
  const VolunteersChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 260.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Volunteers per Place",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BarChart(
                BarChartData(
                  backgroundColor: Colors.white,
                  maxY: 2,
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false, // إلغاء الخطوط العمودية
                    horizontalInterval: 0.2, // نفس interval تبع اليسار
                    getDrawingHorizontalLine: (value) {
                      return FlLine(
                        color: Colors.grey.shade400,
                        strokeWidth: 1,
                        dashArray: null, // مهم جداً 👈 هيك بصير الخط متصل
                      );
                    },
                  ),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 0.2,
                        reservedSize: 40,
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          switch (value.toInt()) {
                            case 0:
                              return const Text("Al-Shifa");
                            case 1:
                              return const Text("Al-Noor");
                            case 2:
                              return const Text("Hope");
                            default:
                              return const Text("");
                          }
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  barGroups: [
                    BarChartGroupData(
                      x: 0,
                      barRods: [
                        BarChartRodData(
                          toY: 1,
                          color: Colors.pink,
                          width: 22,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ],
                    ),
                    BarChartGroupData(
                      x: 1,
                      barRods: [
                        BarChartRodData(
                          toY: 1.6,
                          color: Colors.pink,
                          width: 22,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ],
                    ),
                    BarChartGroupData(
                      x: 2,
                      barRods: [
                        BarChartRodData(
                          toY: 1,
                          color: Colors.pink,
                          width: 22,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ],
                    ),
                  ],
                  extraLinesData: ExtraLinesData(
                    extraLinesOnTop: true,
                    verticalLines: [
                      VerticalLine(
                        x: -0.5, // عند محور Y
                        color: Colors.black,
                        strokeWidth: 2,
                      ),
                    ],
                    horizontalLines: [
                      HorizontalLine(
                        y: 0, // عند محور X
                        color: Colors.black,
                        strokeWidth: 1,
                      ),
                    ],
                  ),
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (group) {
                        return Colors.white; // لون خلفية الكونتينر
                      },
                      // tooltipBgColor: Colors.black87, // لون خلفية الكونتينر
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          rod.toY.toString(), // القيمة اللي تظهر
                          const TextStyle(
                            color: Colors.black, // لون الخط داخل الكونتينر
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
