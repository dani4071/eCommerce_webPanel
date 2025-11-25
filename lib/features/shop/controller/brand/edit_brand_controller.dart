import 'package:ecommerce_admin_panel/data/repositories/brand/brand_repository.dart';
import 'package:ecommerce_admin_panel/features/media/controllers/media_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/brand/brand_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/brand_category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/brand_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/loaders/snackbar.dart';
import '../../../../utils/Network/network_manager.dart';
import '../../../../utils/popups/full_screen_loader.dart';
import '../../models/image_model.dart';

class editBrandController extends GetxController {
  static editBrandController get instance => Get.find();


  final loading = false.obs;
  RxString imageURL = ''.obs;
  final isFeatured = false.obs;
  final name = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final repository = Get.put(brandRepository());
  final List<categoryModel> selectedCategories = <categoryModel>[].obs;


  // Init Data
  void init(brandModel brand) {
    name.text = brand.name;
    imageURL.value = brand.image;
    isFeatured.value = brand.isFeatured;
    if (brand.brandCategories != null) {
      selectedCategories.addAll(brand.brandCategories ?? []);
    }
  }


  // Toggle category selection
  void toggleSelection(categoryModel category) {
    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
  }


  // Method to reset fields
  void resetField() {
    name.clear();
    loading(false);
    isFeatured(false);
    imageURL.value = '';
    selectedCategories.clear();
  }

  void pickImage() async
  {
    final controller = Get.put(mediaController());
    List<ImageModel>? selectedImages = await controller
        .selectedImageFromMedia();

    //handle the selected image
    if (selectedImages != null && selectedImages.isNotEmpty) {
      // set the selected image to the main image or perform any other action
      ImageModel selectedImage = selectedImages.first;
      // upload the main image using the selectedImage
      imageURL.value = selectedImage.url;
    }
  }

  //// video 46
  // Update brand
  Future<void> updateBrand(brandModel brand) async
  {
    try {
      // Start Loading
      danFullScreenLoader.popUpCircular();

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        danFullScreenLoader.stopLoading();
        return;
      }

      // Form validation
      if (!formKey.currentState!.validate()) {
        danFullScreenLoader.stopLoading();
        return;
      }


      // Is Data Updated
      bool isBrandUpdated = false;
      //// this if here basically checks if the user actually updated any of the values before it will do the update, else the update will not trigger
      if (brand.image != imageURL.value || brand.name != name.text.trim() ||
          brand.isFeatured != isFeatured.value) {
        isBrandUpdated = true;

        // Map Data
        brand.image = imageURL.value;
        brand.name = name.text.trim();
        brand.isFeatured = isFeatured.value;
        brand.updatedAt = DateTime.now();


        // call repository to update
        await repository.updateBrand(brand);
      }


      // update brandCategories
      if (selectedCategories.isNotEmpty) await updateBrandCategories(brand);


      // update brand data in products
      if (isBrandUpdated) await updateBrandInProducts(brand);


      // update all data list
      brandController.instance.updateItemFromLists(brand);


      // Remove loader
      danFullScreenLoader.stopLoading();


      // success message & redirect
      danLoaders.successSnackBar(
          title: 'Congratulations', message: 'New Record has been added.');
    } catch (e) {
      danFullScreenLoader.stopLoading();
      danLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }


  // update categories of this brand
  updateBrandCategories(brandModel brand) async
  {
    // fetch all brand categories
    final brandCategories = await repository.getCategoriesOfSpecificBrand(
        brand.id);

    // selected categories Ids
    final selectedCategoriesIds = selectedCategories.map((e) => e.id);


    // Identify categories to remove
    final categoriesToRemove = brandCategories.where((existingCategory) =>
    !selectedCategoriesIds.contains(existingCategory.categoryId)).toList();


    // Remove unselected categorie
    for (var categoryToRemove in categoriesToRemove) {
      await brandRepository.instance.deleteBrandCategory(
          categoryToRemove.id ?? '');
    }

    // Identify new categories to add
    final newCategoriesToAdd = selectedCategories.where((newCactegory) =>
    !brandCategories.any((existingCategory) =>
    existingCategory.categoryId == newCactegory.id))
        .toList();

    // Add new categories
    for (var newCategory in newCategoriesToAdd) {
      var brandCategory = brandCategoryModel(brandId: brand.id, categoryId: newCategory.id);
      brandCategory.id = await brandRepository.instance.createBrandCategory(brandCategory);
    }
  }

  // update products of this brand
  updateBrandInProducts(brandModel brand) async {}


}