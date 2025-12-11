import 'package:ecommerce_admin_panel/features/media/controllers/media_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/image_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_variation_model.dart';
import 'package:get/get.dart';

class productImageController extends GetxController {
  static productImageController get instance => Get.find();



  // Rx Observable for the selected thumbnail image
  Rx<String?> selectedThumbnailImageUrl = Rx<String?>(null);


  // List to store additional product images i.e so we can be able to get more than 2 images
  final RxList<String> additionalProductImagesUrls = <String>[].obs;


  // Pick thumbnail images from media
  void selectThumbnailImage() async
  {
    final controller = Get.put(mediaController());
    List<ImageModel>? selectedImages = await controller.selectedImageFromMedia();


    // Handle the selected images
    if (selectedImages != null && selectedImages.isNotEmpty) {
      // set the selected image to the main image or perform any other action
      ImageModel selectedImage = selectedImages.first;

      // update the main image using the selectedImage
      selectedThumbnailImageUrl.value = selectedImage.url;
    }
  }


  void selectedVariationImage(productVariationModel variation) async
  {
    final controller = Get.put(mediaController());
    List<ImageModel>? selectedImages = await controller.selectedImageFromMedia();


    // handle the selected images
    if(selectedImages != null && selectedImages.isNotEmpty) {
      // set the selected image to the main image or perform any other action
      ImageModel selectedImage = selectedImages.first;
      // upload the main image using the selectedImage
      variation.image.value = selectedImage.url;
    }
  }

  // Pick multiple image from media
  void selectMultipleProductImages() async
  {
    final controller = Get.put(mediaController());
    List<ImageModel>? selectedImages = await controller.selectedImageFromMedia(multipleSelection: true, selectedUrls: additionalProductImagesUrls);


    // Handle the selected images
    if (selectedImages != null && selectedImages.isNotEmpty) {
      additionalProductImagesUrls.assignAll(selectedImages.map((e) => e.url));
    }
  }


  // Function to remove product image
  Future<void> removeImage(int index) async
  {
    additionalProductImagesUrls.removeAt(index);
  }
}