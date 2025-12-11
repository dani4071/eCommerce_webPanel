import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/repositories/order/order_repository.dart';
import 'package:ecommerce_admin_panel/data/repositories/user/user_repository.dart';
import 'package:ecommerce_admin_panel/features/shop/models/address_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/order_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/user_model.dart';
import 'package:ecommerce_admin_panel/utils/formatters/formatter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/model/user_model.dart';


class orderDetailsController extends GetxController {
  static orderDetailsController get instance => Get.find();


  RxBool loading = true.obs;
  Rx<orderModel> order = orderModel.empty().obs;
  Rx<addressModel> address = addressModel.empty().obs;
  Rx<UserModel> customer = UserModel.empty().obs;
  final _userRepository = Get.put(UserRepository());


  // String get formattedPhoneNo => danFormatter.formatPhoneNumber(phoneNumber);


  // -- load customer order
  Future<void> getCustomerOfCurrentOrder() async {
    try {
      // show loader while loading categories
      loading.value = true;

      final user = await _userRepository.fetchUserDetails(order.value.userId);
      customer.value = user;

      print("----------------------------${customer.value}-----------------------------------");
      print('Here:${customer.value.email}');
      print('Here:${address.value.name}');

    } catch (e) {
      danLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      loading.value = false;
    }
  }
}