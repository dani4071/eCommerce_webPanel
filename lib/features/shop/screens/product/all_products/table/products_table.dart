import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/data_table/paginated_data_table.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/all_banners/table/table_source.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/all_products/table/table_source.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:flutter/material.dart';

class productsTable extends StatelessWidget {
  const productsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return danPaginatedDataTable(
      minWidth: 1000,
      // tableHeight: 700,
      // dataRowHeight: 64,

      /// half
      // minWidth: 700,
      // minWidth: 600,
      // tableHeight: 800,
      // dataRowHeight: 100,
      columns: [
        DataColumn2(label: Text('Product'),
          fixedWidth: !danDeviceUtils.isDesktopScreen(context) ? 300 : 400
        ),
        DataColumn2(label: Text('Stock')),
        DataColumn2(label: Text('Brand')),
        DataColumn2(label: Text('Price')),
        DataColumn2(label: Text('Date')),
        DataColumn2(label: Text('Action'), fixedWidth: 100),
      ],
      source: productsRow(),
    );
  }
}
