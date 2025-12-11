import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/repositories/product/product_repository.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_attribute_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_image_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_variation_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/brand_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_model.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/edit_product/widgets/variations_widget.dart';
import 'package:ecommerce_admin_panel/utils/Network/network_manager.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../utils/popups/full_screen_loader.dart';

class createProductController extends GetxController {
  static createProductController get instance => Get.find();


  // Observers for loading state and product details
  final isLoading = false.obs;
  final productType = ProductType.single.obs;
  final productVisibility = ProductVisibilty.hidden.obs;

  // Controllers and keys
  final stockPriceFormKey = GlobalKey<FormState>();
  final productRepositoryy = Get.put(productRepository());
  final titleDescriptionFormKey = GlobalKey<FormState>();

  // Text editing controllers for input fields
  TextEditingController title = TextEditingController();
  TextEditingController stock = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController salePrice = TextEditingController();
  TextEditingController description = TextEditingController();
  TextEditingController brandTextField = TextEditingController();

  // Rx observables for selected brands and categories
  final Rx<brandModel?> selectedBrand = Rx<brandModel?>(null);
  final RxList<categoryModel> selectedCategories = <categoryModel>[].obs;


  // Flags for tracking different tasks
  RxBool thumbnailUploader = false.obs;
  RxBool additionalImageUploader = false.obs;
  RxBool productDataUploader = false.obs;
  RxBool categoriesRelationshipUploader = false.obs;


  // Function to create a new product
  Future<void> createProduct() async
  {
    try {
      // show process dialog
      danFullScreenLoader.popUpCircular();


      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected) {
        danFullScreenLoader.stopLoading();
        return;
      }


      // Validate title and description
      if(!titleDescriptionFormKey.currentState!.validate()) {
        danFullScreenLoader.stopLoading();
        return;
      }

      // validate stock and pricing form if ProductType = single
      if(productType.value == ProductType.single && !stockPriceFormKey.currentState!.validate()) {
        danFullScreenLoader.stopLoading();
        return;
      }

      // ensure a brand is selected
      if (selectedBrand.value == null) throw 'Select Brand for this product';


      // check variation data if productType = variable
      if (productType.value == ProductType.variable && productVariationController.instance.productVariations.isEmpty) {
        throw 'There are no variations for the product Type variable. Create some variation or change product type';
      }

      if (productType.value == ProductType.variable) {
        final variationCheckFailed = productVariationController.instance.productVariations.any((element) =>
            element.price.isNaN ||
            element.price < 0 ||
            element.salePrice.isNaN ||
            element.salePrice < 0 ||
            element.stock.isNaN ||
            element.stock < 0 ||
            element.image.value.isEmpty);
        if (variationCheckFailed) throw 'Variation data is not accurate. Please recheck variations';
      }

      // Upload product Thumbnail Image
      thumbnailUploader.value = true;
      final imageController = productImageController.instance;
      if (imageController.selectedThumbnailImageUrl.value == null) throw 'Select Product Thumbnail Image';

      // Additional product image
      additionalImageUploader.value = true;


      // Product variation Images
      final variations = productVariationController.instance.productVariations;
      if (productType.value == ProductType.single && variations.isNotEmpty) {
        // If admin added variation and then changed the product Type, remove all variations
        productVariationController.instance.resetAllValues();
        variations.value = [];
      }


      // Map product Data to productModel
      final newRecord = productModel(
        id: '',
        sku: '',
        isFeatured: true,
        title: title.text.trim(),
        brand: selectedBrand.value,
        productVariations: variations,
        description: description.text.trim(),
        productType: productType.value.toString(),
        stock: int.tryParse(stock.text.trim()) ?? 0,
        price: double.tryParse(price.text.trim()) ?? 0,
        images: imageController.additionalProductImagesUrls,
        salePrice: double.tryParse(salePrice.text.trim()) ?? 0,
        thumbnail: imageController.selectedThumbnailImageUrl.value ?? '',
        productAttributes: productAttributeController.instance.productAttributes,
        date: DateTime.now(),
      );

      // call repository to create new product
      productDataUploader.value = true;
      newRecord.id = await productRepository.instance.createProduct(newRecord);

      // Register product categories if any
      if (selectedCategories.isNotEmpty) {
        if (newRecord.id.isEmpty) throw 'Error Storing data. Try again';


        // Loop through selected product categories
        categoriesRelationshipUploader.value = true;
        for (var category in selectedCategories) {
          // Map Data
          final productCategory = productCategoryModel(productId: newRecord.id, categoryId: category.id);
          await productRepository.instance.createProductCategory(productCategory);
        }
      }


      // Update product list
      productController.instance.addItemToList(newRecord);

      // Close the progress loader
      danFullScreenLoader.stopLoading();


      // show success message loader
      showCompleteDialog();
    } catch (e) {
      danFullScreenLoader.stopLoading();
      danLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }


  void showCompleteDialog()
  {
    Get.dialog(
      AlertDialog(
        title: Text('Congratulations'),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
              Get.back();
            },
            child: Text('Go to Products'),
          )
        ],
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(danImage.t2AppLogo, height: 200, width: 200,),
            SizedBox(height: danSizes.spacebtwItems,),
            Text('Congratulations', style: Theme.of(Get.context!).textTheme.headlineSmall,),
            SizedBox(height: danSizes.spacebtwItems,),
            Text('Your Product has been Created'),
          ],
        ),
      )
    );
  }


  void resetValues() {
    isLoading.value = false;
    productType.value = ProductType.single;
    productVisibility.value = ProductVisibilty.hidden;
    stockPriceFormKey.currentState?.reset();
    titleDescriptionFormKey.currentState?.reset();
    title.clear();
    description.clear();
    stock.clear();
    price.clear();
    salePrice.clear();
    brandTextField.clear();
    selectedBrand.value = null;
    selectedCategories.clear();
    productVariationController.instance.resetAllValues();
    productAttributeController.instance.resetProductAttributes();

    // Reset Upload Flags
    thumbnailUploader.value = false;
    additionalImageUploader.value = false;
    productDataUploader.value = false;
    categoriesRelationshipUploader.value = false;
  }




}