import 'dart:typed_data';

import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/media/controllers/media_controller.dart';
import 'package:ecommerce_admin_panel/features/media/screens/media/widgets/folder_dropdown.dart';
import 'package:ecommerce_admin_panel/features/shop/models/image_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:get/get.dart';

class mediaUploader extends StatelessWidget {
  const mediaUploader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = mediaController.instance;
    return Obx(
      () => controller.showImagesUploaderSection.value
          ? Column(
              children: [
                // Drag and Drop Area
                danCircularContainer(
                  height: 250,
                  showBorder: true,
                  borderColor: danColors.borderPrimary,
                  backgroundColor: danColors.primaryBackground,
                  padding: EdgeInsets.all(danSizes.defaultSpace),
                  child: Column(
                    children: [
                      Expanded(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            DropzoneView(
                              mime: ['image/jpeg', 'image/png'],
                              cursor: CursorType.Default,
                              operation: DragOperation.copy,
                              onLoaded: () => print('Dropp lodedd'),
                              onError: (ev) => print('Zone error: $ev'),
                              onHover: () => print('zone hovered'),
                              onLeave: () => print('zone leftt'),
                              onCreated: (ctrl) =>
                                  controller.dropzoneController = ctrl,
                              onDropInvalid: (ev) =>
                                  print('Zonee invalid mime: $ev'),
                              onDropMultiple: (ev) async {
                                print('Zone drop multiple');
                              },
                              onDrop: (file) async {
                                final bytes = await controller
                                    .dropzoneController
                                    .getFileData(file);
                                final image = ImageModel(
                                  url: '',
                                  file: file,
                                  folder: '',
                                  filename: file.name,
                                  localImageToDisplay: Uint8List.fromList(
                                    bytes,
                                  ),
                                );
                                controller.selectedImageToUpload.add(image);
                              },
                            ),

                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  'assets/logos/2bubble_black.png',
                                  width: 50,
                                  height: 50,
                                ),
                                SizedBox(height: danSizes.spacebtwItems),

                                Text('Drag and Drop Images here'),
                                SizedBox(height: danSizes.spacebtwItems),
                                OutlinedButton(
                                  onPressed: () =>
                                      controller.selectLocalImage(),
                                  child: Text('Select Images'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: danSizes.spacebtwItems),

                // heading locally selected images
                if (controller.selectedImageToUpload.isNotEmpty)
                  danCircularContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // heading
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Folders dropdown
                            Row(
                              children: [
                                Text(
                                  'Select Folder',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineSmall,
                                ),
                                SizedBox(width: danSizes.spacebtwItems),
                                mediaFolderDropDown(
                                  onChanged: (MediaCategory? newValue) {
                                    if (newValue != null) {
                                      controller.selectedPath.value = newValue;
                                    }
                                  },
                                ),
                              ],
                            ),

                            Row(
                              children: [
                                TextButton(
                                  onPressed: () =>
                                      controller.selectedImageToUpload.clear(),
                                  child: Text('Remove All'),
                                ),
                                SizedBox(width: danSizes.spacebtwItems),
                                danDeviceUtils.isMobileScreen(context)
                                    ? SizedBox.shrink()
                                    : SizedBox(
                                        width: danSizes.buttonwidth,
                                        child: ElevatedButton(
                                          onPressed: () => controller
                                              .uploadImageConfirmation(),
                                          child: Text('upload'),
                                        ),
                                      ),
                              ],
                            ),
                          ],
                        ),

                        SizedBox(height: danSizes.spacebtwsections),

                        Wrap(
                          alignment: WrapAlignment.start,
                          spacing: danSizes.spacebtwItems / 2,
                          runSpacing: danSizes.spacebtwItems / 2,
                          children: controller.selectedImageToUpload
                              .where(
                                (image) => image.localImageToDisplay != null,
                              )
                              .map(
                                (element) => danRoundedImage(
                                  width: 90,
                                  height: 90,
                                  padding: danSizes.sm,
                                  imageType: ImageType.memory,
                                  memoryImage: element.localImageToDisplay,
                                  backgroundColor: danColors.primaryBackground,
                                ),
                              )
                              .toList(),
                        ),
                        SizedBox(height: danSizes.spacebtwsections),
                        danDeviceUtils.isMobileScreen(context)
                            ? SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () =>
                                      controller.uploadImageConfirmation(),
                                  child: Text('Upload'),
                                ),
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                  ),
              ],
            )
          : SizedBox.shrink(),
    );
  }
}
