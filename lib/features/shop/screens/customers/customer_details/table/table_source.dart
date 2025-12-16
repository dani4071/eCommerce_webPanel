import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/customer/customer_details_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/order_model.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/all_categories/widgets/table_action_icon_button.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:iconsax/iconsax.dart';


class customerOrderRows extends DataTableSource {
  final controller = customerDetailsController();

  @override
  DataRow? getRow(int index) {
    // final order = orderModel(id: 'id', totalAmount: 235.5, status: OrderStatus.shipped, orderDate: DateTime.now(), items: [], shippingCost: 0.0, taxCost: 0.0);
    // const totalAmount = '2545.3';
    final order = controller.filteredCustomerOrders[index];
    final totalAmount = order.items.fold<double>(0, (previousValue, element) => previousValue + element.price);
    return DataRow2(
      selected: false,
      onTap: () => Get.toNamed(danRoutes.orderDetails, arguments: order),
      cells: [

        DataCell(Text(order.id.toString(), style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: danColors.primary),)),
        DataCell(Text(order.formattedOrderDate)),
        DataCell(Text('${order.items.length} Items')),
        DataCell(
          danCircularContainer(
            radius: danSizes.cardRadiusSm,
            padding: EdgeInsets.symmetric(vertical: danSizes.sm, horizontal: danSizes.md),
            backgroundColor: danHelperFunction.getOrderStatusColor(order.status).withOpacity(0.1),
            child: Text(
              order.status.name.capitalize.toString(),
              style: TextStyle(color: danHelperFunction.getOrderStatusColor(order.status)),
            ),
          ),
        ),
        DataCell(Text('\$$totalAmount'))
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => controller.filteredCustomerOrders.length;

  @override
  int get selectedRowCount => controller.selectedRows.where((selected) => selected).length;




}