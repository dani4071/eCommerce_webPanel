import 'dart:typed_data';
import 'package:ecommerce_admin_panel/common/widgets/dialog/dialog.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/circular_loader.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/repositories/media/media_repository.dart';
import 'package:ecommerce_admin_panel/features/media/screens/media/widgets/media_content.dart';
import 'package:ecommerce_admin_panel/features/media/screens/media/widgets/media_uploader.dart';
import 'package:ecommerce_admin_panel/features/shop/models/image_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/constants/text_strings.dart';
import 'package:ecommerce_admin_panel/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
// import 'dart:html' as html;



class mediaController extends GetxController {
  static mediaController get instance => Get.find();

  final RxBool loading = false.obs;

  final int initialLoadCount = 20;
  final int loadMoreCount = 25;


  late DropzoneViewController dropzoneController;
  final RxBool showImagesUploaderSection = false.obs;
  final Rx<MediaCategory> selectedPath = MediaCategory.folders.obs;
  final RxList<ImageModel> selectedImageToUpload = <ImageModel>[].obs;


  final RxList<ImageModel> allImages = <ImageModel>[].obs;
  final RxList<ImageModel> allBannerImages = <ImageModel>[].obs;
  final RxList<ImageModel> allProductImages = <ImageModel>[].obs;
  final RxList<ImageModel> allBrandImages = <ImageModel>[].obs;
  final RxList<ImageModel> allCategoryImages = <ImageModel>[].obs;
  final RxList<ImageModel> allUserImages = <ImageModel>[].obs;


  final MediaRepository mediaRepository = MediaRepository();



  //get images
  void getMediaImages() async
  {
    try {
      loading.value = true;

      RxList<ImageModel> targetList = <ImageModel>[].obs;

      if(selectedPath.value == MediaCategory.banners && allBannerImages.isEmpty) {
        targetList = allBannerImages;
      } else if (selectedPath.value == MediaCategory.brands && allBannerImages.isEmpty) {
        targetList = allBrandImages;
      } else if (selectedPath.value == MediaCategory.categories && allCategoryImages.isEmpty) {
        targetList = allCategoryImages;
      } else if (selectedPath.value == MediaCategory.products && allProductImages.isEmpty) {
        targetList = allProductImages;
      } else if (selectedPath.value == MediaCategory.users && allUserImages.isEmpty) {
        targetList = allUserImages;
      }


      final images = await mediaRepository.fetchImagesFromDatabase(selectedPath.value, initialLoadCount,);
      targetList.assignAll(images);

      loading.value = false;
    } catch (e) {
      loading.value = false;
      danLoaders.errorSnackBar(
          title: 'Oh Snap',
          message: 'Unable to fetch images, something went wrong, Try again buddyyy!!',
      );
    }

  }


  // Load More Images
  loadMoreMediaImages() async
  {
    try {
      loading.value = true;
      RxList<ImageModel> targetList = <ImageModel>[].obs;

      if(selectedPath.value == MediaCategory.banners) {
        targetList = allBannerImages;
      } else if (selectedPath.value == MediaCategory.brands) {
        targetList = allBrandImages;
      } else if (selectedPath.value == MediaCategory.categories) {
        targetList = allCategoryImages;
      } else if (selectedPath.value == MediaCategory.products) {
        targetList = allProductImages;
      } else if (selectedPath.value == MediaCategory.users) {
        targetList = allUserImages;
      }

      final images = await mediaRepository.loadMoreImagesFromDatabase(selectedPath.value, initialLoadCount, targetList.last.createdAt ?? DateTime.now());
      targetList.assignAll(images);

      loading.value = false;
    } catch (e) {
      loading.value = false;
      danLoaders.errorSnackBar(
        title: 'Oh Snap',
        message: 'Unable to fetch images, something went wrong, Try again buddy!',
      );
    }

  }



  /// from chatGPT
  Future<void> selectLocalImage() async
  {
    final files = await dropzoneController.pickFiles(
      multiple: true,
      mime: ['image/jpeg', 'image/png'],
    );

    if (files.isNotEmpty) {
      for (final file in files) {
        print("object 2");
        // No need for `if (file is html.File)`
        final bytes = await dropzoneController.getFileData(file);
        final image = ImageModel(
          url: '',
          folder: '',
          filename: file.name,
          localImageToDisplay: Uint8List.fromList(bytes),
        );
        selectedImageToUpload.add(image);
        print("object 3");
      }
    }
  }



  /// OG
  // Future<void> selectLocalImage() async
  // {
  //   final files = await dropzoneController.pickFiles(multiple: true, mime: ['image/jpeg', 'image/png']);
  //
  //   if(files.isNotEmpty)
  //   {
  //     for (var file in files) {
  //       print("object 2");
  //       if (file is html.File) {
  //         print("object 3");
  //         final bytes = await dropzoneController.getFileData(file);
  //         final image = ImageModel(
  //           url: '',
  //           // file: file,
  //           folder: '',
  //           filename: file.name,
  //           localImageToDisplay: Uint8List.fromList(bytes),
  //         );
  //         selectedImageToUpload.add(image);
  //       }
  //     }
  //   }
  // }



  void uploadImageConfirmation()
  {
    if (selectedPath.value == MediaCategory.folders) {
      danLoaders.warningSnackBar(title: 'Select Folder',
          message: 'Please select the Folder in Order to upload the Image');
      return;
    }

    danDialogs.defaultDialog(
      context: Get.context!,
      title: 'Upload Images',
      confrimText: 'Upload',
      onConfirm: () async => await uploadImages(),
      content: 'Are you sure you want to upload all the images in ${selectedPath
          .value.name.toUpperCase()} folder?',
    );
  }



  Future<void> uploadImages() async
  {
    try {
      // remove confirmation box
      Get.back();

      // loader
      uploadImagesLoader();

      // Get the selected category
      MediaCategory selectedCategory = selectedPath.value;


      // Get the corresponding list to update
      RxList<ImageModel> targetList;

      // check the selected category and upload the corresponding list
      switch (selectedCategory) {
        case MediaCategory.banners:
          targetList = allBannerImages;
          break;
        case MediaCategory.brands:
          targetList = allBrandImages;
          break;
        case MediaCategory.categories:
          targetList = allCategoryImages;
          break;
        case MediaCategory.products:
          targetList = allProductImages;
          break;
        case MediaCategory.users:
          targetList = allUserImages;
          break;
        default:
          return;
      }

      /// the below is the one chat gpt gave me, not everything about it is correct, by that i mean i had to manually add the data its not getting, refer to image model line 56, video 26

      // upload and add images to the target list
      // using a reverse loop to avoid 'Concurrent modification during iteration' error
      for (int i = selectedImageToUpload.length - 1; i >= 0; i--) {
        var selectedImage = selectedImageToUpload[i];

        // Here, `file` is likely html.File or already Uint8List
        final bytes = selectedImage.localImageToDisplay!; // assuming you stored Uint8List when picking

        // upload image to the storage
        final ImageModel uploadedImage = await mediaRepository.uploadImageFileInStorage(
          fileBytes: bytes,  // <-- change function to accept Uint8List
          path: getSelectedPath(),
          imageName: selectedImage.filename,
        );

        // upload image to firestore
        uploadedImage.mediaCategory = selectedCategory.name;
        final id = await mediaRepository.uploadImageFileInDatabase(uploadedImage);

        uploadedImage.id = id;


        selectedImageToUpload.removeAt(i);
        targetList.add(uploadedImage);
      }

      // stop loader after successful upload
      danFullScreenLoader.stopLoading();

    } catch (e) {
      // stop loader in case of an error
      danFullScreenLoader.stopLoading();

      // show a warning snack bar
      danLoaders.warningSnackBar(
          title: 'Error Uploading Images',
          message: 'Something went wrong while uploading your imgaes'
      );
    }
  }



  void uploadImagesLoader()
  {
    showDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (context) =>
            PopScope(
              canPop: false,
              child: AlertDialog(
                title: Text('Uploading Images'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Lottie.asset(
                      danImage.loadingAnimation, height: 300, width: 300,),
                    SizedBox(height: danSizes.spacebtwItems,),
                    Text('Sit Tight, Your Images are uploading...'),
                  ],
                ),
              ),
            )
    );
  }



  String getSelectedPath()
  {
    String path = '';
    switch (selectedPath.value) {
      case MediaCategory.banners:
        path = danTexts.bannersStoragePath;
        break;
      case MediaCategory.brands:
        path = danTexts.brandsStoragePath;
        break;
      case MediaCategory.categories:
        path = danTexts.categoriesStoragePath;
        break;
      case MediaCategory.products:
        path = danTexts.productsStoragePath;
        break;
      case MediaCategory.users:
        path = danTexts.usersStoragePath;
        break;
      default:
        path = 'Others';
    }

    return path;
  }


  void removeCloudImageConfirmation(ImageModel image)
  {
    // Delete Confirmation
    danDialogs.defaultDialog(
      context: Get.context!,
      content: 'Are you sure you want to delete this image?',
      onConfirm: () {
        // Close the previous dialog image popup
        Get.back();

        removeCloudImage(image);
      }
    );

  }


  void removeCloudImage(ImageModel image) async
  {
    try {

      // close the removeCloudImageConfrimation() Dialog
      Get.back();

      Get.defaultDialog(
        title: '',
        barrierDismissible: false,
        backgroundColor: Colors.blue,
        content: PopScope(
          canPop: false,
          child: SizedBox(
            width: 150,
            height: 150,
            child: danCircularLoader(),
          ),
        )
      );

      /// i no too understand here video 29 12:36

      // which folder is selected, which folder is displaying images
      // Get the corrresponding list to update
      RxList<ImageModel> targetList;

      // Check seleted category
      switch (selectedPath.value) {
        case MediaCategory.banners:
          targetList = allBannerImages;
          break;
        case MediaCategory.brands:
          targetList = allBrandImages;
          break;
        case MediaCategory.categories:
          targetList = allCategoryImages;
          break;
        case MediaCategory.products:
          targetList = allProductImages;
          break;
        case MediaCategory.users:
          targetList = allUserImages;
          break;
        default:
          return;
      }

      // Remove from the list
      targetList.remove(image);
      update();


      // Delete Image
      await mediaRepository.deleteFileFromStorage(image);

      danFullScreenLoader.stopLoading();
      danLoaders.successSnackBar(title: 'Image Deleted', message: 'Image succefully deleted from your cloud storage');
    } catch (e) {
      danFullScreenLoader.stopLoading();
      danLoaders.errorSnackBar(title: 'oh Snap', message: e.toString());
    }
  }



  // images selection bottom sheet
  Future<List<ImageModel>?> selectedImageFromMedia({List<String>? selectedUrls, bool allowSelection = true, bool multipleSelection = false}) async {

    showImagesUploaderSection.value = true;


    List<ImageModel>? selectedImages = await Get.bottomSheet<List<ImageModel>>(
      isScrollControlled: true,
      backgroundColor: danColors.primaryBackground,
      FractionallySizedBox(
        heightFactor: 1,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(danSizes.defaultSpace),
            child: Column(
              children: [
                mediaUploader(),
                mediaContent(
                  allowSelection: allowSelection,
                  alreadySelectedUrls: selectedUrls ?? [],
                  allowMultipleSelection: multipleSelection,
                )
              ],
            ),
          ),
        ),
      )
    );

    return selectedImages;
  }
}