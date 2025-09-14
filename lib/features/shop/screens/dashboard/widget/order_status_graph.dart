import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/dashboard/dashboard_controller.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/helpers/helper_functions.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../../utils/constants/enums.dart';

class orderStatusPieChart extends StatelessWidget {
  const orderStatusPieChart({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = dashboardController.instance;
    return danCircularContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order Status', style: Theme.of(context).textTheme.headlineSmall,),
          SizedBox(height: danSizes.spacebtwsections,),


          // Graph
          SizedBox(
            height: 400,
            child: PieChart(
              PieChartData(
                sections: controller.orderStatusData.entries.map((entry){
                  final status = entry.key;
                  final count = entry.value;

                  return PieChartSectionData(
                    radius: 100,
                    title: count.toString(),
                    value: count.toDouble(),
                    color: danHelperFunction.getOrderStatusColor(status),
                    titleStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  );
                }).toList(),
                pieTouchData: PieTouchData(
                  touchCallback: (FlTouchEvent event, pieTouchResponse) {
                    // Handle touch events here is needed
                  },
                  enabled: true,
                )
              )
            ),
          ),

          // show status and color Meta
          SizedBox(
            width: double.infinity,
            child: DataTable(
              columns: [
                DataColumn(label: Text('Status')),
                DataColumn(label: Text('Orders')),
                DataColumn(label: Text('Total')),
              ],
              rows: controller.orderStatusData.entries.map((entry) {
                final OrderStatus status = entry.key;
                final int count = entry.value;
                final totalAmount = controller.totalAmounts[status] ?? 0 ;

                return DataRow(
                  cells: [
                    DataCell(
                      Row(
                        children: [
                          danCircularContainer(width: 20, height: 20, backgroundColor: danHelperFunction.getOrderStatusColor(status),),
                          Expanded(child: Text(' ${controller.getDisplayStatusName(status)}')),
                        ],
                      ),
                    ),
                    DataCell(Text(count.toString())),
                    DataCell(Text('\$${totalAmount.toStringAsFixed(2)}'))
                  ]);
              }).toList(),
            ),
          )
        ],
      ),
    );
  }
}
