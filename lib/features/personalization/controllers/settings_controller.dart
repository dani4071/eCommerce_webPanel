import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/features/media/controllers/media_controller.dart';
import 'package:ecommerce_admin_panel/features/personalization/models/setting_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/image_model.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/customers/customer_details/widgets/shipping_address.dart';
import 'package:ecommerce_admin_panel/utils/Network/network_manager.dart';
import 'package:ecommerce_admin_panel/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/repositories/settings/settings_repository.dart';


class settingsController extends GetxController {
  static settingsController get instance => Get.find();


  // observable variables
  RxBool loading = false.obs;
  Rx<settingsModel> settings = settingsModel().obs;

  final formKey = GlobalKey<FormState>();
  final appNameController = TextEditingController();
  final taxController = TextEditingController();
  final shippingController = TextEditingController();
  final freeShippingThresholdController = TextEditingController();


  // Dependencies
  final settingRepository = Get.put(settingsRepository());

  @override
  void onInit() {
    // fetch setting details on controller initialization
    fetchSettingsDetails();
    super.onInit();
  }

  // fetches settings details from the repository
  Future<settingsModel> fetchSettingsDetails() async
  {
    try {
      loading.value = true;
      final settings = await settingRepository.getSettings();
      this.settings.value = settings;


      appNameController.text = settings.appName;
      taxController.text = settings.taxRate.toString();
      shippingController.text = settings.shippingCost.toString();
      freeShippingThresholdController.text = settings.freeShippingThreshold == null ? '' : settings.freeShippingThreshold.toString();


      loading.value = false;
      return settings;
    } catch (e) {
      danLoaders.errorSnackBar(title: 'something went wrong.', message: e.toString());
      return settingsModel();
    }
  }


  void updateAppLogo() async
  {
    try {
      loading.value = true;
      final controller = Get.put(mediaController());
      List<ImageModel>? selectedImages = await controller.selectedImageFromMedia();

      // Handle the selected image
      if(selectedImages != null && selectedImages.isNotEmpty) {
        // set the selected image to the main image or perform any other action
        ImageModel selectedImage = selectedImages.first;


        // update profile in firebase
        await settingRepository.updateSingleField({'appLogo': selectedImage.url});


        // update the main image using the selectedImage
        settings.value.appLogo = selectedImage.url;
        settings.refresh();

        danLoaders.successSnackBar(title: 'Congratulations', message: 'App Logo has been updated.');
      }
      loading.value = false;
    } catch (e){
      loading.value = false;
      danLoaders.errorSnackBar(title: 'Oh snap', message: e.toString());
    }
  }


  void updateSettingInformation() async {
    print('Here!');
    try {
      loading.value = true;

      /// check internet connectivity
      // final isConnected = await NetworkManager.instance.isConnected();
      // if (!isConnected) {
      //   danFullScreenLoader.stopLoading();
      //   return;
      // }

      // Form validation
      if (!formKey.currentState!.validate()) {
        danFullScreenLoader.stopLoading();
        return;
      }

      settings.value.appName = appNameController.text.trim();
      settings.value.taxRate = double.tryParse(taxController.text..trim()) ?? 0.0;
      settings.value.shippingCost = double.tryParse(shippingController.text.trim()) ?? 0.0;
      settings.value.freeShippingThreshold = double.tryParse(freeShippingThresholdController.text.trim()) ?? 0.0;

      await settingRepository.updateSettingDetails(settings.value);
      settings.refresh();

      loading.value = false;
      danLoaders.successSnackBar(title: 'Congratulations', message: 'App settings has been updated.');
    } catch (e) {
      loading.value;
      danLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }

}