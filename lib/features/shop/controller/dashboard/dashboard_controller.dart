import 'package:ecommerce_admin_panel/data/abstract/base_data_table_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/customer/customer_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/order/order_controller.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/helpers/helper_functions.dart';
import 'package:get/get.dart';

import '../../models/order_model.dart';


class dashboardController extends danBaseController<orderModel> {
  static dashboardController get instance => Get.find();


  final orderControllerr = Get.put(orderController());
  final customerControllerr = Get.put(customerController());

  // for flow chart
  final RxList<double> weeklySales = <double>[].obs;

  // for pie chart

  final RxMap<OrderStatus, int> orderStatusData = <OrderStatus, int>{}.obs;
  final RxMap<OrderStatus, double> totalAmounts = <OrderStatus, double>{}.obs;


  // static final List<orderModel> orders = [
  //   orderModel(
  //     id: 'CWT0012',
  //     status: OrderStatus.delivered,
  //     totalAmount: 265,
  //     orderDate: DateTime(2024, 5, 20),
  //     deliveryDate: DateTime(2024, 5, 20),
  //     items: [],
  //     shippingCost: 1.0,
  //     taxCost: 2.0,
  //   ),
  //   orderModel(
  //     id: 'CWT0013',
  //     status: OrderStatus.shipped,
  //     totalAmount: 333,
  //     orderDate: DateTime(2024, 5, 20),
  //     deliveryDate: DateTime(2024, 5, 21),
  //     items: [],
  //     shippingCost: 1.0,
  //     taxCost: 2.0,
  //   ),
  //   orderModel(
  //     id: 'CWT0014',
  //     status: OrderStatus.shipped,
  //     totalAmount: 432,
  //     orderDate: DateTime(2024, 5, 19),
  //     deliveryDate: DateTime(2024, 5, 28),
  //     items: [],
  //     shippingCost: 1.0,
  //     taxCost: 2.0,
  //   ),
  //   orderModel(
  //     id: 'CWT0015',
  //     status: OrderStatus.pending,
  //     totalAmount: 11,
  //     orderDate: DateTime(2024, 5, 21),
  //     deliveryDate: DateTime(2024, 5, 2),
  //     items: [],
  //     shippingCost: 1.0,
  //     taxCost: 2.0,
  //   ),
  //   orderModel(
  //     id: 'CWT0016',
  //     status: OrderStatus.processing,
  //     totalAmount: 12,
  //     orderDate: DateTime(2024, 5, 13),
  //     deliveryDate: DateTime(2024, 5, 22),
  //     items: [],
  //     shippingCost: 1.0,
  //     taxCost: 2.0,
  //   ),
  // ];

  @override
  Future<List<orderModel>> fetchItems() async {
    // fetch orders if empty
    if (orderControllerr.allItems.isEmpty) {
      await orderControllerr.fetchItems();
    }

    // fetch customer if empty
    if (customerControllerr.allItems.isEmpty) {
      await customerControllerr.fetchItems();
    }

    // calculate weekly sales
    _calculateWeeklySales();

    // calculate order status counts
    _calculateOrderStatusData();

    return orderControllerr.allItems;
  }

  void _calculateWeeklySales() {
    // reset weeklySales to zero
    weeklySales.value = List<double>.filled(7, 0.0);

    for (var order in orderControllerr.allItems) {
      final DateTime orderWeekStart = danHelperFunction.getStartOfWeek(
          order.orderDate);


      // check if the order is within the current week
      if (orderWeekStart.isBefore(DateTime.now()) &&
          orderWeekStart.add(Duration(days: 7)).isAfter(DateTime.now())) {
        int index = (order.orderDate.weekday - 1) % 7;

        // Ensure the index is non-negative
        index = index < 0 ? index + 7 : index;

        weeklySales[index] += order.totalAmount;


        print('OrderDate: ${order
            .orderDate}, CurrentWeekDay: $orderWeekStart,  Index: $index');
      }
    }

    print('Weekly Sales: $weeklySales');
  }

  void _calculateOrderStatusData() {
    // reset status data
    orderStatusData.clear();

    // Map to store total amounts for each status
    totalAmounts.value = {for (var status in OrderStatus.values) status: 0.0};


    for (var order in orderControllerr.allItems) {
      // count order
      final status = order.status;
      orderStatusData[status] = (orderStatusData[status] ?? 0) + 1;

      // calculate total amount for each status
      totalAmounts[status] = (totalAmounts[status] ?? 0) + order.totalAmount;
    }
  }

  String getDisplayStatusName(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.processing:
        return 'Processing';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
      default:
        return 'Unknown';
    }
  }

  @override
  bool containsSearchQuery(orderModel item, String query) => false;

  @override
  Future<void> deleteItem(orderModel item) async {}

}