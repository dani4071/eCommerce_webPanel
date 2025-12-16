import 'package:ecommerce_admin_panel/common/widgets/icons/dan_circular_icon.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/loader.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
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
          Row(
            children: [
              danCircularIcon(
                iconn: Iconsax.graph,
                backGroundColor: Colors.brown.withOpacity(0.1),
                color: Colors.brown,
                size: danSizes.md,
              ),
              SizedBox(height: danSizes.spacebtwItems,),
              Text('Weekly Sales', style: Theme
                  .of(context)
                  .textTheme
                  .headlineSmall,),
            ],
          ),
          SizedBox(height: danSizes.spacebtwsections,),

          // Graph
          Obx(() =>
            controller.weeklySales.isNotEmpty ?
            SizedBox(
              height: 400,
              child: BarChart(
                BarChartData(
                  titlesData: buildFLTilesData(controller.weeklySales),
                  borderData: FlBorderData(show: true,
                      border: Border(
                          top: BorderSide.none, right: BorderSide.none)),
                  gridData: FlGridData(
                    show: true,
                    drawHorizontalLine: true,
                    drawVerticalLine: false,
                    horizontalInterval: 200,
                  ),
                  barGroups: controller.weeklySales
                      .asMap()
                      .entries
                      .map((entry) =>
                      BarChartGroupData(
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
                      touchTooltipData: BarTouchTooltipData(
                          getTooltipColor: (_) => danColors.secondary),
                      touchCallback: danDeviceUtils.isDesktopScreen(context) ? (
                          barTouchEvent, barTouchReponse) {} : null
                  ),
                ),
              ),
            ) : SizedBox(height: 400, child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [danLoaderAnimation()],),),
          )

        ],
      ),
    );
  }

  FlTitlesData buildFLTilesData(List<double> weeklySales) {
    // calculate step height for the left pricing
    double maxOrder = weeklySales.reduce((a, b) => a > b ? a : b).toDouble();
    double stepHeight = (maxOrder / 10).ceilToDouble();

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
      leftTitles: AxisTitles(sideTitles: SideTitles(
          showTitles: true, interval: stepHeight <= 0 ? 500 : stepHeight, reservedSize: 50)),
      rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
    );
  }
}
