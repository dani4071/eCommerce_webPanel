import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/data_table/paginated_data_table.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/customer/customer_details_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/all_categories/table/table_source.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/customers/customer_details/table/table_source.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class customerOrderTable extends StatelessWidget {
  const customerOrderTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = customerDetailsController.instance;

    return Obx(() {

      // customer & selected row are hidden => just to update the UI => obx => [ProductRows]

      return danPaginatedDataTable(
        minWidth: 550,
        tableHeight: 640,
        dataRowHeight: kMinInteractiveDimension,
        sortAscending: controller.sortAscending.value,
        sortColumnIndex: controller.sortColumnIndex.value,
        columns: [
          DataColumn2(label: Text('Order ID'), onSort: (columnIndex, ascending) => controller.sortById(columnIndex, ascending)),
          DataColumn2(label: Text('Date')),
          DataColumn2(label: Text('Items')),
          DataColumn2(label: Text('Status'), fixedWidth: danDeviceUtils.isMobileScreen(context) ? 100 : null,),
          DataColumn2(label: Text('Amount'), numeric: true),
        ],
        source: customerOrderRows(),
      );
    });
  }
}
