import 'package:ecommerce_admin_panel/features/shop/screens/dashboard/widget/weekly_sales.dart' as controller;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../../common/custom_shapes/containers/circular_container.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/device/device_utility.dart';
import '../../../controller/dashboard/dashboard_controller.dart';

class danWeeklySalesGraph extends StatelessWidget {
  const danWeeklySalesGraph({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(dashboardController());
    return danCircularContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Weekly Sales', style: Theme.of(context).textTheme.headlineSmall,),
          SizedBox(height: danSizes.spacebtwsections,),

          // Graph
          SizedBox(
            height: 400,
            child: BarChart(
              BarChartData(
                titlesData: buildFLTilesData(),
                borderData: FlBorderData(show: true, border: Border(top: BorderSide.none, right: BorderSide.none)),
                gridData: FlGridData(
                  show: true,
                  drawHorizontalLine: true,
                  drawVerticalLine: false,
                  horizontalInterval: 200,
                ),
                barGroups: controller.weeklySales.asMap().entries.map((entry) => BarChartGroupData(
                    x: entry.key,
                    barRods: [
                      BarChartRodData(
                          width: 30,
                          toY: entry.value,
                          color: danColors.primary,
                          borderRadius: BorderRadius.circular(danSizes.sm)
                      )
                    ]
                )
                ).toList(),
                groupsSpace: danSizes.spacebtwItems,
                barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(getTooltipColor: (_) => danColors.secondary),
                    touchCallback: danDeviceUtils.isDesktopScreen(context) ? (barTouchEvent, barTouchReponse) {} : null
                ),
              ),
            ),
          )

        ],
      ),
    );
  }
  FlTitlesData buildFLTilesData() {
    return FlTitlesData(
      show: true,
      bottomTitles: AxisTitles(
          sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {

                // Map index to the desired day of the week
                final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

                // Calculate the index and ensure it wraps around for the correct day
                final index = value.toInt() % days.length;

                // Get the day corresponding to the calculate index
                final day = days[index];

                return SideTitleWidget(space: 0, axisSide: AxisSide.bottom,
                  child: Text(day),);
              }
          )
      ),
      leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, interval: 200, reservedSize: 50)),
      rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
    );
  }
}
