import 'package:ecommerce_admin_panel/data/abstract/base_data_table_controller.dart';
import 'package:ecommerce_admin_panel/data/repositories/banner/banner_repository.dart';
import 'package:ecommerce_admin_panel/features/shop/models/banner_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class bannerController extends danBaseController<bannerModel> {
  static bannerController get instance => Get.find();

  final _bannerRepository = Get.put(bannerRepository());



  @override
  Future<void> deleteItem(bannerModel item) async
  {
    await _bannerRepository.deleteBanner(item.id ?? "");
  }

  @override
  Future<List<bannerModel>> fetchItems() async
  {
    return await _bannerRepository.getAllBanners();
  }


  String formatRoute(String route)
  {
    if (route.isEmpty) return '';
    // Remove the leading '/'
    String formatted = route.substring(1);


    // capitalize the first character
    formatted = formatted[0].toUpperCase() + formatted.substring(1);

    return formatted;
  }


  @override
  bool containsSearchQuery(bannerModel item, String query)
  {
    return false;
  }

}