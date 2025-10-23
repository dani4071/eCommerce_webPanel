import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/oders/all_orders/table/table_source.dart';
import 'package:flutter/material.dart';

import '../../../../../../common/widgets/data_table/paginated_data_table.dart';
import '../../../../../../utils/device/device_utility.dart';

class orderTable extends StatelessWidget {
  const orderTable({super.key});

  @override
  Widget build(BuildContext context) {
    return danPaginatedDataTable(
      minWidth: 700,
      columns: [
        DataColumn2(label: Text('Order ID')),
        DataColumn2(label: Text('Date')),
        DataColumn2(label: Text('Items')),
        DataColumn2(label: Text('Status'), fixedWidth: danDeviceUtils.isMobileScreen(context) ? 120 : null),
        DataColumn2(label: Text('Amount')),
        DataColumn2(label: Text('Action'), fixedWidth: 100),
      ],
      source: orderRows(),
    );
  }
}
