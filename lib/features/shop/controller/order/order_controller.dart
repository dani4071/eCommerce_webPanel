import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/abstract/base_data_table_controller.dart';
import 'package:ecommerce_admin_panel/data/repositories/order/order_repository.dart';
import 'package:ecommerce_admin_panel/features/shop/models/order_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class orderController extends danBaseController<orderModel> {
  static orderController get instance => Get.find();



  RxBool statusLoader = false.obs;
  var orderStatus = OrderStatus.delivered.obs;
  final _orderRepository = Get.put(orderRepository());


  @override
  Future<List<orderModel>> fetchItems() async
  {
    sortAscending.value = false;
    return await _orderRepository.getAllOrders();
  }

  @override
  bool containsSearchQuery(orderModel item, String query)
  {
    return item.id.toLowerCase().contains(query.toLowerCase());
  }

  @override
  Future<void> deleteItem(orderModel item) async
  {
    await _orderRepository.deleteOrder(item.docId);
  }

  void sortById(int sortColumnIndex, bool ascending)
  {
    sortByProperty(sortColumnIndex, ascending, (orderModel o) => o.totalAmount.toString().toLowerCase());
  }

  void sortByDate(int sortColumnIndex, bool ascending)
  {
    sortByProperty(sortColumnIndex, ascending, (orderModel o) => o.orderDate.toString().toLowerCase());
  }


  // update product status
  Future<void> updateOrderStatus(orderModel order, OrderStatus newStatus) async
  {
    try {
      statusLoader.value = true;
      order.status = newStatus;
      await _orderRepository.updateOrderSpecificValue(order.docId, {'status': newStatus.toString()});
      updateItemFromLists(order);
      orderStatus.value = newStatus;
      danLoaders.successSnackBar(title: 'updated', message: 'Order Status Updated');
    } catch (e) {
      danLoaders.warningSnackBar(title: 'Oh snap!', message: e.toString());
    } finally {
      statusLoader.value = false;
    }
  }











}