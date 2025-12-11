import 'package:ecommerce_admin_panel/common/widgets/dialog/dialog.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_variation_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_attribute_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class productAttributeController extends GetxController{
  static productAttributeController get instance => Get.find();


  final isLoading = false.obs;
  final attributesFormKey = GlobalKey<FormState>();
  TextEditingController attributeName = TextEditingController();
  TextEditingController attributes = TextEditingController();
  final RxList<productAttributeModel> productAttributes = <productAttributeModel>[].obs;

  void addNewAttribute()
  {
    // Form validation
    if(!attributesFormKey.currentState!.validate()) {
      return;
    }


    // Add Attributes to the list of attribute
    productAttributes.add(productAttributeModel(name: attributeName.text.trim(),
        values: attributes.text.trim().split('|').toList()));


    // clear text fields after adding
    attributeName.text = '';
    attributes.text = '';
  }


  void removeAttribute(int index, BuildContext context)
  {
    // show a confirmation dialog
    danDialogs.defaultDialog(
      context: context,
      onConfirm: () {
        // User confirmed, remove the attribute
        Navigator.of(context).pop();
        productAttributes.removeAt(index);


        // Reset productVariations when removing an attribute
        productVariationController.instance.productVariations.value = [];
      }
    );
  }


  // Function to reset productAttributes
  void resetProductAttributes()
  {
    productAttributes.clear();
  }


}