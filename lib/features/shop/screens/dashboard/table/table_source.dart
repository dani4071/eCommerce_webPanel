import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/dashboard/dashboard_controller.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';

class orderRows extends DataTableSource{
  @override
  DataRow? getRow(int index) {
    final order = dashboardController.orders[index];
    return DataRow2(cells: [
      DataCell(
        Text(
          '${order.id}',
          style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: danColors.primary),
        )
      ),
      DataCell(Text(order.formattedOrderDate)),
      DataCell(Text('5 items')),

      DataCell(danCircularContainer(
        radius: danSizes.cardRadiusSm,
        padding: EdgeInsets.symmetric(vertical: danSizes.xs, horizontal: danSizes.md),
        backgroundColor: danHelperFunction.getOrderStatusColor(order.status).withOpacity(0.1),
        child: Text(
          order.status.name.capitalize.toString(),
          style: TextStyle(color: danHelperFunction.getOrderStatusColor(order.status)),
        ),
      ),),
      DataCell(Text('\$${order.totalAmount}')),
    ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => dashboardController.orders.length;

  @override
  int get selectedRowCount => 0;
  
}
