import 'package:ecommerce_admin_panel/common/widgets/loaders/circular_loader.dart';
import 'package:ecommerce_admin_panel/data/repositories/product/product_repository.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/category/category_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_attribute_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_image_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_variation_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/brand_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_variation_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/loaders/snackbar.dart';
import '../../../../utils/Network/network_manager.dart';
import '../../../../utils/popups/full_screen_loader.dart';
import '../../models/product_category_model.dart';

class editProductController extends GetxController {
  static editProductController get instance => Get.find();

  // Observables for loading state and product variations
  final isLoading = false.obs;
  final selectedCategoriesLoader = false.obs;
  final productType = ProductType.single.obs;
  final productVisibility = ProductVisibilty.hidden.obs;

  // Controllers and keys
  final variationsController = Get.put(productVariationController());
  final attributesController = Get.put(productAttributeController());
  final imagesController = Get.put(productImageController());
  final productRepositoryy = Get.put(productRepository());
  final stockPriceFormKey = GlobalKey<FormState>();
  final titleDescriptionFormKey = GlobalKey<FormState>();

  // Text editing controllers for input fields
  TextEditingController title = TextEditingController();
  TextEditingController description = TextEditingController();
  TextEditingController stock = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController salePrice = TextEditingController();
  TextEditingController brandTextField = TextEditingController();

  // Rx observable for selected brand and categories
  final Rx<brandModel?> selectedBrand = Rx<brandModel?>(null);
  final RxList<categoryModel> selectedCategories = <categoryModel>[].obs;
  final List<categoryModel> alreadyAddedCategories = <categoryModel>[];

  // flags for tracking different tasks
  RxBool thumbnailUploader = true.obs;
  RxBool productDataUploader = false.obs;
  RxBool additionalImagesUploader = true.obs;
  RxBool categoriesRelationshipUploader = false.obs;

  // Initialize Product Data
  void initProductData(productModel product)
  {
    try {
      isLoading.value = true;

      // basic information
      title.text = product.title;
      description.text = product.description ?? '';
      productType.value = product.productType == ProductType.single.toString()
          ? ProductType.single
          : ProductType.variable;

      // Stock & Pricing (assuming productType and ProductVisibility are handle elsewhere)
      if (product.productType == ProductType.single.toString()) {
        stock.text = product.stock.toString();
        price.text = product.price.toString();
        salePrice.text = product.salePrice.toString();
      }

      // product Brand
      selectedBrand.value = product.brand;
      brandTextField.text = product.brand?.name ?? '';

      //product thumbnail and images
      if (product.images != null) {
        // set the first image as the thumbnail
        imagesController.selectedThumbnailImageUrl.value = product.thumbnail;

        // Add the images to additional ProductImagesUrl
        imagesController.additionalProductImagesUrls.assignAll(
          product.images ?? [],
        );
      }

      // Product attribute & variations (assuming you have a method to fetch variations in productVarirationController)
      attributesController.productAttributes.assignAll(
        product.productAttributes ?? [],
      );
      variationsController.productVariations.assignAll(
        product.productVariations ?? [],
      );
      variationsController.initializeVariationControllers(
        product.productVariations ?? [],
      );

      isLoading.value = false;

      update();
    } catch (e) {
      if (kDebugMode) print(e);
    }
  }

  Future<List<categoryModel>> loadSelectedCategories(String productId) async
  {
    selectedCategoriesLoader.value = true;

    // Product categories
    final productCategories = await productRepositoryy.getProductCategories(
      productId,
    );
    final categoriesController = Get.put(categoryController());
    if (categoriesController.allItems.isEmpty)
      await categoriesController.fetchItems();

    final categoriesIds = productCategories.map((e) => e.categoryId).toString();
    final categories = categoriesController.allItems
        .where((element) => categoriesIds.contains(element.id))
        .toList();
    selectedCategories.assignAll(categories);
    alreadyAddedCategories.assignAll(categories);
    selectedCategoriesLoader.value = false;
    return categories;
  }

  // Function to create a edit product
  Future<void> editProduct(productModel product) async
  {
    try {
      // show process dialog
      danCircularLoader();

      // final isConnected = await NetworkManager.instance.isConnected();
      // if(!isConnected) {
      //   danFullScreenLoader.stopLoading();
      //   return;
      // }

      // Validate title and description
      if (!titleDescriptionFormKey.currentState!.validate()) {
        danFullScreenLoader.stopLoading();
        return;
      }

      // validate stock and pricing form if ProductType = single
      if (productType.value == ProductType.single &&
          !stockPriceFormKey.currentState!.validate()) {
        danFullScreenLoader.stopLoading();
        return;
      }

      // ensure a brand is selected
      if (selectedBrand.value == null) throw 'Select Brand for this product';

      // check variation data if productType = variable
      if (productType.value == ProductType.variable &&
          productVariationController.instance.productVariations.isEmpty) {
        throw 'There are no variations for the product Type variable. Create some variation or change product type';
      }

      if (productType.value == ProductType.variable) {
        final variationCheckFailed = productVariationController
            .instance
            .productVariations
            .any(
              (element) =>
                  element.price.isNaN ||
                  element.price < 0 ||
                  element.salePrice.isNaN ||
                  element.salePrice < 0 ||
                  element.stock.isNaN ||
                  element.stock < 0 ||
                  element.image.value.isEmpty,
            );
        if (variationCheckFailed)
          throw 'Variation data is not accurate. Please recheck variations';
      }

      // Upload product Thumbnail Image
      final imageController = productImageController.instance;
      if (imageController.selectedThumbnailImageUrl.value == null ||
          imageController.selectedThumbnailImageUrl.value!.isEmpty) {
        throw 'Select Product Thumbnail Image';
      }

      // upload product variation if any

      // Product variation Images
      var variations = productVariationController.instance.productVariations;

      if (productType.value == ProductType.single && variations.isNotEmpty) {
        // If admin added variation and then changed the product Type, remove all variations
        productVariationController.instance.resetAllValues();
        variations.value = [];
      }

      product.sku = '';
      product.isFeatured = true;
      product.title = title.text.trim();
      product.brand = selectedBrand.value;
      product.description = description.text.trim();
      product.productType = productType.value.toString();
      product.stock = int.tryParse(stock.text.trim()) ?? 0;
      product.price = double.tryParse(price.text.trim()) ?? 0;
      product.images = imageController.additionalProductImagesUrls;
      product.salePrice = double.tryParse(salePrice.text.trim()) ?? 0;
      product.thumbnail = imageController.selectedThumbnailImageUrl.value ?? '';
      product.productAttributes =
          productAttributeController.instance.productAttributes;
      product.productVariations = variations;

      // call repository to create new product
      productDataUploader.value = true;
      await productRepository.instance.updateProduct(product);

      // Register product categories if any
      if (selectedCategories.isNotEmpty) {
        // loop through selected product categories
        categoriesRelationshipUploader.value = true;

        // Get the existing category IDs
        List<String> existingCategoryIds = alreadyAddedCategories
            .map((category) => category.id)
            .toList();

        for (var category in selectedCategories) {
          // check if the category is not already associated with the product
          if (!existingCategoryIds.contains(category.id)) {
            // Map Data
            final productCategory = productCategoryModel(
              productId: product.id,
              categoryId: category.id,
            );
            await productRepository.instance.createProductCategory(
              productCategory,
            );
          }
        }

        for (var existingCategoryId in existingCategoryIds) {
          // check if the category is not present in the selected categories
          if (!selectedCategories.any(
            (category) => category.id == existingCategoryId,
          )) {
            // remove the association
            await productRepository.instance.removeProductCategory(
              product.id,
              existingCategoryId,
            );
          }
        }
      }

      // Update product list
      productController.instance.updateItemFromLists(product);

      // Close the progress loader
      danFullScreenLoader.stopLoading();
    } catch (e) {
      danFullScreenLoader.stopLoading();
      danLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }



  /// i dont think down here follow

  final RxList<productVariationModel> productVariations =
      <productVariationModel>[].obs;

  // Lists to store controllers for each variation attribute
  List<Map<productVariationModel, TextEditingController>> stockControllersList =
      [];
  List<Map<productVariationModel, TextEditingController>> priceControllersList =
      [];
  List<Map<productVariationModel, TextEditingController>>
  salePriceControllersList = [];
  List<Map<productVariationModel, TextEditingController>>
  descriptionControllersList = [];

  // Instance of productAttributesController
  final attributeController = Get.put(productAttributeController());

  void initializeVariationControllers(List<productVariationModel> variations)
  {
    // Clear existing lists
    stockControllersList.clear();
    priceControllersList.clear();
    salePriceControllersList.clear();
    descriptionControllersList.clear();

    // Initialize controllers for each variation
    for (var variation in variations) {
      // Stock controllers
      Map<productVariationModel, TextEditingController> stockControllers = {};
      stockControllers[variation] = TextEditingController(
        text: variation.stock.toString(),
      );
      stockControllersList.add(stockControllers);

      // Price Controllers
      Map<productVariationModel, TextEditingController> priceController = {};
      priceController[variation] = TextEditingController(
        text: variation.price.toString(),
      );
      priceControllersList.add(priceController);
    }
  }
}
