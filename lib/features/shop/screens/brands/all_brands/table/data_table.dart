import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/data_table/paginated_data_table.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/all_brands/table/table_source.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/all_categories/table/table_source.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class brandTable extends StatelessWidget {
  const brandTable({super.key});

  @override
  Widget build(BuildContext context) {
    return danPaginatedDataTable(
      minWidth: 700,
      tableHeight: 700,
      dataRowHeight: 64,
      columns: [
        DataColumn2(
          label: Text('Brand'),
          fixedWidth: danDeviceUtils.isMobileScreen(Get.context!) ? null : 200,
        ),
        DataColumn2(label: Text('Categories')),
        DataColumn2(
          label: Text('Featured'),
          fixedWidth: danDeviceUtils.isMobileScreen(Get.context!) ? null : 100,
        ),
        DataColumn2(
          label: Text('Date'),
          fixedWidth: danDeviceUtils.isMobileScreen(Get.context!) ? null : 200,
        ),
        DataColumn2(
          label: Text('Action'),
          fixedWidth: danDeviceUtils.isMobileScreen(Get.context!) ? null : 100,
        ),
      ],
      source: brandRows(),
    );
  }
}
