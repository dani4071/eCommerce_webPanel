import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/dashboard/dashboard_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/order/order_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/order_model.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/all_banners/widgets/table_action_icon_button.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class orderRows extends DataTableSource {

  final controller = orderController.instance;

  @override
  DataRow? getRow(int index) {
    // final order = OrderModel(id: 'id', totalAmount: 365, status: OrderStatus.pending, orderDate: DateTime.now(),);
    // final order = dashboardController.orders[index];
    final order = controller.filteredItems[index];

    return DataRow2(
      onTap: () => Get.toNamed(danRoutes.orderDetails, arguments: order, parameters: {'orderId': order.docId}),
      selected: controller.selectedRows[index],
      onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(
          Text(
            order.id,
            style: Theme.of(
              Get.context!,
            ).textTheme.bodyLarge!.apply(color: danColors.primary),
          ),
        ),
        DataCell(Text(order.formattedOrderDate)),
        DataCell(Text('${order.items.length} Items')),

        DataCell(
          danCircularContainer(
            radius: danSizes.cardRadiusSm,
            padding: EdgeInsets.symmetric(
              vertical: danSizes.xs,
              horizontal: danSizes.md,
            ),
            backgroundColor: danHelperFunction.getOrderStatusColor(order.status).withOpacity(0.1),
            child: Text(
              order.status.name.capitalize.toString(),
              style: TextStyle(
                color: danHelperFunction.getOrderStatusColor(order.status),
              ),
            ),
          ),
        ),
        DataCell(Text('\$${order.totalAmount}')),
        DataCell(
          danTableActionbuttons(
            view: true,
            edit: false,
            onViewPressed: ()=> Get.toNamed(danRoutes.orderDetails, arguments: order, parameters: {'orderId': order.docId}),
            onDeletePressed: () => controller.confirmAndDeleteItem(order),
          )
        )
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  // int get rowCount => 6;
  int get rowCount => controller.filteredItems.length;

  @override
  int get selectedRowCount => controller.selectedRows.where((selected) => selected).length;
}
