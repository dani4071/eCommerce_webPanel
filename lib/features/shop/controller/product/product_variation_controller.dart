import 'package:ecommerce_admin_panel/common/widgets/dialog/dialog.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_attribute_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_variation_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../screens/product/create_product/widgets/attributes_widget.dart' as attributesController;



class productVariationController extends GetxController{
  static productVariationController get instance => Get.find();

  // Observations for loading state and product variations
  final isLoading = false.obs;
  final RxList<productVariationModel> productVariations = <productVariationModel>[].obs;


  // List to store controllers for each variation attribute
  List<Map<productVariationModel, TextEditingController>> stockControllersList = [];
  List<Map<productVariationModel, TextEditingController>> priceControllersList = [];
  List<Map<productVariationModel, TextEditingController>> salePriceControllersList = [];
  List<Map<productVariationModel, TextEditingController>> descriptionControllersList = [];


  final attributesController = Get.put(productAttributeController());

  void initializeVariationControllers(List<productVariationModel> variations)
  {
    // clear exiting lists
    stockControllersList.clear();
    priceControllersList.clear();
    salePriceControllersList.clear();
    descriptionControllersList.clear();


    // Initialize controllers for each variation
    for (var variation in variations){

      // Stock controllers
      Map<productVariationModel, TextEditingController> stockControllers = {};
      stockControllers[variation] = TextEditingController(text: variation.stock.toString());
      stockControllersList.add(stockControllers);


      // Price Controllers
      Map<productVariationModel, TextEditingController> priceController = {};
      priceController[variation] = TextEditingController(text: variation.price.toString());
      priceControllersList.add(priceController);

      // sale price controller
    }
  }


  void removeVariations(BuildContext context)
  {
    danDialogs.defaultDialog(
      context: context,
      title: 'Remove Variations',
      onConfirm: () {
        productVariations.value = [];
        resetAllValues();
        Navigator.of(context).pop();
      }
    );
  }

  void generateVariationConfirmation(BuildContext context)
  {
    danDialogs.defaultDialog(
      context: context,
      confrimText: 'Generate',
      title: 'Generate Variations',
      content: 'Once the variation are created, you cannot add more attribute. In order to add more variation, you have to delete aby of the attributes',
      onConfirm: () => generateVariationsFromAttributes(),
    );
  }


  // Function to generate variations from attributes
  void generateVariationsFromAttributes()
  {
    // close the previous Popup
    Get.back();

    final List<productVariationModel> variations = [];

    // check if there are attributes
    if(attributesController.productAttributes.isNotEmpty) {
      // Get all combinations of attribute values, [[Green, Blue], [Small, Large]]
      final List<List<String>> attributeCombinations = getCombinations(attributesController.productAttributes.map((attr) => attr.values ?? <String>[]).toList());

      // Generate ProductVariation for each combination
      for (final combination in attributeCombinations) {
        final Map<String, String> attributeValues = Map.fromIterables(attributesController.productAttributes.map((attr) => attr.name ?? ''), combination);

        // You can set default values for other properties if needed
        final productVariationModel variation = productVariationModel(id: UniqueKey().toString(), attributeValues: attributeValues);


        variations.add(variation);

        // create controllers
        final Map<productVariationModel, TextEditingController> stockControllers = {};
        final Map<productVariationModel, TextEditingController> priceControllers = {};
        final Map<productVariationModel, TextEditingController> salePriceControllers = {};
        final Map<productVariationModel, TextEditingController> descriptionControllers = {};

        // assuming variation is your current productVariationModel
        stockControllers[variation] = TextEditingController();
        priceControllers[variation] = TextEditingController();
        salePriceControllers[variation] = TextEditingController();
        descriptionControllers[variation] = TextEditingController();

        // Add the maps to their respect list
        stockControllersList.add(stockControllers);
        priceControllersList.add(priceControllers);
        salePriceControllersList.add(salePriceControllers);
        descriptionControllersList.add(descriptionControllers);
      }
    }


    // Assign the generated variations to the productVariations list
    productVariations.assignAll(variations);
  }


  // Get all combination of attribute values
  List<List<String>> getCombinations(List<List<String>> lists)
  {
    // the result list that will store all combinations
    final List<List<String>> result = [];

    // start combining attributes from the first one
    combine(lists, 0, <String>[], result);

    // return the final list of combination
    return result;
  }

  // Helper function to recursively combine attribute values
  void combine(List<List<String>> lists, int index, List<String> current, List<List<String>> result)
  {
    // if we have reached the end of the lists, add the current combination to the result
    if(index == lists.length) {
      result.add(List.from(current));
      return;
    }


    // iterate over the values of the current attribute
    for (final item in lists[index]) {
      // create an updated list with the current value added
      final List<String> update = List.from(current)..add(item);

      // Recursively combine with the next attribute
      combine(lists, index + 1, update, result);
    }
  }


  void resetAllValues()
  {
    productVariations.clear();
    stockControllersList.clear();
    priceControllersList.clear();
    salePriceControllersList.clear();
    descriptionControllersList.clear();
  }


}