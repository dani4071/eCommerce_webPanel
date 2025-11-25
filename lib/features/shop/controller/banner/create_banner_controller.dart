import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/repositories/banner/banner_repository.dart';
import 'package:ecommerce_admin_panel/features/media/controllers/media_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/banner/banner_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/banner_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/image_model.dart';
import 'package:ecommerce_admin_panel/routes/app_screens.dart';
import 'package:ecommerce_admin_panel/utils/Network/network_manager.dart';
import 'package:ecommerce_admin_panel/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class createBannerController extends GetxController {
  static createBannerController get instance => Get.find();


  final imageURL = ''.obs;
  final loading = false.obs;
  final isActive = false.obs;
  final RxString targetScreen = appScreens.allAppScreenItems[0].obs;
  final formKey = GlobalKey<FormState>();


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

  /// Register new banner
  Future<void> createBanner() async {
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



      // Map Data
      final newRecord = bannerModel(
        id: '',
        active: isActive.value,
        imageUrl: imageURL.value,
        targetScreen: targetScreen.value
      );


      // call repository to create new banner and update id
      newRecord.id = await bannerRepository.instnace.createBanner(newRecord);


      // update all data list
      bannerController.instance.addItemToList(newRecord);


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