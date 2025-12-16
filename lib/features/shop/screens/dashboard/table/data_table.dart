import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/data_table/paginated_data_table.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/order/order_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/dashboard/table/table_source.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class dashboardOrderTable extends StatelessWidget {
  const dashboardOrderTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = orderController.instance;
    return Obx(() {

      Text(controller.filteredItems.length.toString());
      Text(controller.selectedRows.length.toString());

      // Table
      return danPaginatedDataTable(
        minWidth: 700,
        tableHeight: 500,
        dataRowHeight: danSizes.xl * 1.2,
        sortColumnIndex: controller.sortColumnIndex.value,
        sortAscending: controller.sortAscending.value,
        columns: [
          DataColumn2(label: Text('Order ID'), onSort: (columnIndex, ascending) => controller.sortById(columnIndex, ascending)),
          DataColumn2(label: Text('Date')),
          DataColumn2(label: Text('Items')),
          DataColumn2(label: Text('Status'), fixedWidth: danDeviceUtils.isMobileScreen(context) ? 120 : null),
          DataColumn2(label: Text('Amount')),
        ],
        source: orderRows(),
      );
    });
  }
}
