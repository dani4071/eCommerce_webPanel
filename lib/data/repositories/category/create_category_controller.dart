import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/repositories/brand/brand_repository.dart';
import 'package:ecommerce_admin_panel/features/media/controllers/media_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/brand/brand_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/brand_category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/brand_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/image_model.dart';
import 'package:ecommerce_admin_panel/utils/Network/network_manager.dart';
import 'package:ecommerce_admin_panel/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class createbrandController extends GetxController {
  static createbrandController get instance => Get.find();

  final loading = false.obs;
  RxString imageURL = ''.obs;
  final isFeatured = false.obs;
  final name = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final List<categoryModel> selectedCategories = <categoryModel>[].obs;



  // Toggle category selection
  void toggleSelection(categoryModel category)
  {
    if(selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
  }

  // Method to reset fields
  void resetFields()
  {
    name.clear();
    loading(false);
    isFeatured(false);
    imageURL.value = '';
    selectedCategories.clear();
  }

  void pickImage() async
  {
    final controller = Get.put(mediaController());
    List<ImageModel>? selectedImages = await controller.selectedImageFromMedia();

    //handle the selected image
    if (selectedImages != null && selectedImages.isNotEmpty) {
      // set the selected image to the main image or perform any other action
      ImageModel selectedImage = selectedImages.first;
      // upload the main image using the selectedImage
      imageURL.value = selectedImage.url;
    }
  }


  /// Register new Brand
  Future<void> createBrand() async {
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
      if(!formKey.currentState!.validate()){
        danFullScreenLoader.stopLoading();
        return;
      }

      // Map Data
      final newRecord = brandModel(
        id: '',
        productCount: 0,
        image: imageURL.value,
        name: name.text.trim(),
        createdAt: DateTime.now(),
        isFeatured: isFeatured.value,
      );

      // call repository to create new brand
      newRecord.id = await brandRepository.instance.createBrand(newRecord);

      // Register brand categories if any
      if (selectedCategories.isNotEmpty) {
        if (newRecord.id.isEmpty) throw 'Error storing relational data. Try again';

        // Loop selected brand categories
        for (var category in selectedCategories) {
          // Map Data
          final brandCategory = brandCategoryModel(brandId: newRecord.id, categoryId: category.id);
          await brandRepository.instance.createBrandCategory(brandCategory);
        }

        newRecord.brandCategories ??= [];
        newRecord.brandCategories!.addAll(selectedCategories);
      }


      // update All Data List
      brandController.instance.addItemToList(newRecord);

      // Reset Form
      resetFields();

      // Remove loader
      danFullScreenLoader.stopLoading();


      // success message & redirect
      danLoaders.successSnackBar(title: 'Congratulations', message: 'New Record has been added.');
    } catch (e) {
      danFullScreenLoader.stopLoading();
      danLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }

}