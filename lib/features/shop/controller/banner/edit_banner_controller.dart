import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/features/media/controllers/media_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/banner/banner_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/banner_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/image_model.dart';
import 'package:ecommerce_admin_panel/routes/app_screens.dart';
import 'package:ecommerce_admin_panel/utils/Network/network_manager.dart';
import 'package:ecommerce_admin_panel/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/banner/banner_repository.dart';


class editBannerController extends GetxController {
  static editBannerController get instance => Get.find();


  final imageURL = ''.obs;
  final loading = false.obs;
  final isActive = false.obs;
  final targetScreen = ''.obs;
  final formKey = GlobalKey<FormState>();
  final repository = Get.put(bannerRepository());



  void init(bannerModel banner) {
    imageURL.value = banner.imageUrl;
    isActive.value = banner.active;
    targetScreen.value = banner.targetScreen;
  }


  /// Pick Thumbnail Image from Media
  void pickImage() async {
    final controller = Get.put(mediaController());
    List<ImageModel>? selectedImages = await controller.selectedImageFromMedia();


    if (selectedImages != null && selectedImages.isNotEmpty){
      // Set the selected image to the main image or perform any other action
      ImageModel selectedImage = selectedImages.first;
      // update the main image using the selectedImage
      imageURL.value = selectedImage.url;
    }
  }

  /// update banner
  Future<void> updateBanner(bannerModel banner) async {
    try {
      // start loading
      danFullScreenLoader.popUpCircular();


      // check internet connectivity
      // final isConnected = await NetworkManager.instance.isConnected();
      // if (isConnected) {
      //   danFullScreenLoader.stopLoading();
      //   return;
      // }

      // Form Validation
      if (!formKey.currentState!.validate()){
        danFullScreenLoader.stopLoading();
        return;
      }

      // if Data updated
      if (banner.imageUrl != imageURL.value || banner.targetScreen != targetScreen.value || banner.active != isActive.value) {
        // Map data
        banner.imageUrl = imageURL.value;
        banner.targetScreen = targetScreen.value;
        banner.active = isActive.value;


        // call repository to update
        await repository.updateBanner(banner);
      }

      // update the list
      bannerController.instance.updateItemFromLists(banner);


      // Remove loader
      danFullScreenLoader.stopLoading();

      // success message & redirect
      danLoaders.successSnackBar(title: 'Congratulations', message: 'New Record has been added');
    } catch (e) {
      danFullScreenLoader.stopLoading();
      danLoaders.errorSnackBar(title: 'oh snap', message: e.toString());
    }
  }


}