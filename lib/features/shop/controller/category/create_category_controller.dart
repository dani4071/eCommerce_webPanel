import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/repositories/category/category_repository.dart';
import 'package:ecommerce_admin_panel/features/media/controllers/media_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/category/category_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/image_model.dart';
import 'package:ecommerce_admin_panel/utils/Network/network_manager.dart';
import 'package:ecommerce_admin_panel/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';


class createCategoryController extends GetxController {
  static createCategoryController get instance => Get.find();



  final selectedParent = categoryModel.empty().obs;
  final loading = false.obs;
  RxString imageURL = ''.obs;
  final isFeatured = false.obs;
  final name = TextEditingController();
  final formKey = GlobalKey<FormState>();


  /// init Data


  /// Method to reset field

  /// Pick Thumbnail Image From Media

  /// Register new Category
  Future<void> createCategory() async
  {
    try {

      // start loading
      danFullScreenLoader.popUpCircular();


      // check internet connectivity
      // final isConnected = await NetworkManager.instance.isConnected();
      // if(isConnected) {
      //   danFullScreenLoader.stopLoading();
      //   return;
      // }

      // Form validation
      if(!formKey.currentState!.validate()) {
        danFullScreenLoader.stopLoading();
        return;
      }

      // Map Data
      final newRecord = categoryModel(
        id: '',
        image: imageURL.value,
        name: name.text.trim(),
        createdAt: DateTime.now(),
        isFeatured: isFeatured.value,
        parentId: selectedParent.value.id,
      );

      newRecord.id = await categoryRepository.instance.createCategory(newRecord);

      // Update All Data List
      categoryController.instance.addItemToList(newRecord);


      // Reset Form
      resetFields();

      // Remove Loader
      danFullScreenLoader.stopLoading();


      // Success Message & Redirect
      danLoaders.successSnackBar(title: 'Congratulations', message: 'New Record has been added.');
    } catch (e) {
      danFullScreenLoader.stopLoading();
      danLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }

  void pickImage() async
  {
    final controller = Get.put(mediaController());
    List<ImageModel>? selectedImages = await controller.selectedImageFromMedia();


    // Handle the selected images
    if(selectedImages != null && selectedImages.isNotEmpty) {
      // Set the selected image to the main image or perform any other action
      ImageModel selectedImage = selectedImages.first;
      // update the main image using the selectedImage
      imageURL.value =  selectedImage.url;
    }
  }

  void resetFields()
  {
    selectedParent(categoryModel.empty());
    loading(false);
    isFeatured(false);
    name.clear();
    imageURL.value = '';
  }



}