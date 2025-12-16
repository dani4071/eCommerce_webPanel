import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/icons/dan_circular_icon.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/loader.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/dashboard/dashboard_controller.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/helpers/helper_functions.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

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
          Row(
            children: [
              danCircularIcon(
                iconn: Iconsax.status,
                backGroundColor: Colors.amber.withOpacity(0.1),
                color: Colors.amber,
                size: danSizes.md,
              ),
              SizedBox(height: danSizes.spacebtwItems,),
              Text('Order Status', style: Theme.of(context).textTheme.headlineSmall,),
            ],
          ),
          SizedBox(height: danSizes.spacebtwsections,),


          // Graph
          Obx(
              ()=> controller.orderStatusData.isNotEmpty ?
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
            ) : SizedBox(height: 400, child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [danLoaderAnimation()],),),
          ),

          // show status and color Meta
          SizedBox(
            width: double.infinity,
            child: Obx(
              () => DataTable(
                columns: [
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Orders')),
                  DataColumn(label: Text('Total')),
                ],
                rows: controller.orderStatusData.entries.map((entry) {
                  final OrderStatus status = entry.key;
                  final int count = entry.value;
                  final double totalAmount = controller.totalAmounts[status]!;
                  final String displayStatus = controller.getDisplayStatusName(status);

                  return DataRow(
                    cells: [
                      DataCell(
                        Row(
                          children: [
                            danCircularContainer(width: 20, height: 20, backgroundColor: danHelperFunction.getOrderStatusColor(status),),
                            Expanded(child: Text('$displayStatus')),
                          ],
                        ),
                      ),
                      DataCell(Text(count.toString())),
                      DataCell(Text('\$${totalAmount.toStringAsFixed(2)}'))
                    ]);
                }).toList(),
              ),
            ),
          )
        ],
      ),
    );
  }
}
