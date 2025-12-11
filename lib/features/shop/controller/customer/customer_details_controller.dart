import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/model/user_model.dart';
import 'package:ecommerce_admin_panel/data/repositories/address/address_Repository.dart';
import 'package:ecommerce_admin_panel/data/repositories/user/user_repository.dart';
import 'package:ecommerce_admin_panel/features/shop/models/order_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class customerDetailsController extends GetxController {
  static customerDetailsController get instance => Get.find();

  RxBool ordersLoading = true.obs;
  RxBool addressLoading = true.obs;
  RxInt sortColumnIndex = 1.obs;
  RxBool sortAscending = true.obs;
  RxList<bool> selectedRows = <bool>[].obs;
  Rx<UserModel> customer = UserModel.empty().obs;
  final addressRepositoryy = Get.put(addressRepository());
  final searchTextController = TextEditingController();
  RxList<orderModel> allCustomerOrders = <orderModel>[].obs;
  RxList<orderModel> filteredCustomerOrders = <orderModel>[].obs;


  // Load customer orders
  Future<void> getCustomerOrders() async
  {
    try {
      // show loader while loading categories
      ordersLoading.value = true;

      // fetch customer orders & addresses
      if (customer.value.id != null && customer.value.id!.isNotEmpty) {
        customer.value.orders = await UserRepository.instance.fetchUserOrders(customer.value.id!);
      }

      // update the category list
      allCustomerOrders.assignAll(customer.value.orders ?? []);


      // filter featured categories
      filteredCustomerOrders.assignAll(customer.value.orders ?? []);


      // Add all rows as false [Not selected] & toggle when required
      selectedRows.assignAll(List.generate(customer.value.orders != null ? customer.value.orders!.length : 0, (index) => false));
    } catch (e) {
      danLoaders.errorSnackBar(title: 'Oh snap!', message: e.toString());
    } finally {
      ordersLoading.value = false;
    }
  }



  // -- load customer orders
  Future<void> getCustomerAddress() async
  {
    try {
      // show loader while loading categories
      addressLoading.value = false;


      // fetch customer orders & address
      if (customer.value.id != null && customer.value.id!.isNotEmpty) {
        customer.value.address = await addressRepositoryy.fetchUserAddress(customer.value.id!);
      }
    } catch (e) {
      danLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      addressLoading.value = false;
    }
  }


  // -- Search Query filter
  void searchQuery(String query)
  {
    filteredCustomerOrders.assignAll(
      allCustomerOrders.where((customer) => customer.id.toLowerCase().contains(query.toLowerCase()) || customer.orderDate.toString().contains(query.toLowerCase())),
    );


    // Notify listeners about the change
    update();
  }


  // Sorting related code
  void sortById(int sortColumnIndex, bool ascending)
  {
    sortAscending.value = ascending;
    filteredCustomerOrders.sort((a, b) {
      if (ascending) {
        return a.id.toLowerCase().compareTo(b.id.toLowerCase());
      } else {
        return b.id.toLowerCase().compareTo(a.id.toLowerCase());
      }
    });
    this.sortColumnIndex.value = sortColumnIndex;


    update();
  }

}