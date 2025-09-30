import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_admin_panel/features/shop/models/image_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';


class MediaRepository extends GetxController {
  static MediaRepository get instance => Get.find();

  // firebase storage instance
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // upload any image using File
  // Future<ImageModel> uploadImageFileInStorage({
  //   required html.File file,
  //   required String path,
  //   required String imageName,
  // }) async
  // {
  //   try {
  //     // reference to the storage location
  //     final Reference ref = _storage.ref('$path/$imageName');
  //
  //     // upload file
  //     await ref.putBlob(file);
  //
  //     // Get download Url
  //     final String downloadURL = await ref.getDownloadURL();
  //
  //     // fetch metadata
  //     final FullMetadata metadata = await ref.getMetadata();
  //
  //     return ImageModel.fromFirebaseMetaData(
  //       metadata,
  //       path,
  //       imageName,
  //       downloadURL,
  //     );
  //   } on FirebaseException catch (e) {
  //     throw e.message!;
  //   } on SocketException catch (e) {
  //     throw e.toString();
  //   } on PlatformException catch (e) {
  //     throw e.message!;
  //   } catch (e) {
  //     throw e.toString();
  //   }
  // }

  /// Upload image data in firebase
  Future<String> uploadImageFileInDatabase(ImageModel image) async {
    try {
      final data = await FirebaseFirestore.instance.collection('Images').add(image.toJson());
      return data.id;
    } on FirebaseException catch (e) {
      throw e.message!;
    } on SocketException catch (e) {
      throw e.message;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw e.toString();
    }
  }



  Future<ImageModel> uploadImageFileInStorage({required Uint8List fileBytes,
    required String path,
    required String imageName,}) async
  {
    final ref = FirebaseStorage.instance.ref().child('$path/$imageName');
    await ref.putData(fileBytes);
    final url = await ref.getDownloadURL();

    return ImageModel(url: url, filename: imageName, folder: path);
  }


/// faced some firebase query builder message here, careful
  Future<List<ImageModel>> fetchImagesFromDatabase(
    MediaCategory mediaCategory,
    int loadCount,
  ) async
  {
    try {

      final querySnapshot = await FirebaseFirestore.instance
          .collection('Images')
          .where('mediaCategory', isEqualTo: mediaCategory.name.toString())
          .orderBy('createdAt', descending: true)
          .limit(loadCount)
          .get();

      return querySnapshot.docs.map((e) => ImageModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw e.message!;
    } on SocketException catch (e) {
      throw e.message;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw e.toString();
    }
  }


  // load more images from firebaseStore based on media category, load count, and last fetched date
  Future<List<ImageModel>> loadMoreImagesFromDatabase(
    MediaCategory mediaCategory,
    int loadCount,
    DateTime lastFetchedDate,
  ) async
  {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('Images')
          .where('mediaCategory', isEqualTo: mediaCategory.name.toString())
          .orderBy('createdAt', descending: true).startAfter([lastFetchedDate])
          .limit(loadCount)
          .get();
      return querySnapshot.docs.map((e) => ImageModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw e.message!;
    } on SocketException catch (e) {
      throw e.message;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw e.toString();
    }
  }


  /// if you ever want to delete some image in the firebase storage, video 28 3:20 will show you how to.
  // Delete file from firestore and corresponding document from firebase
  Future<void> deleteFileFromStorage(ImageModel image) async
  {
    try {
      // await FirebaseStorage.instance.ref(image.fullPath).delete();
      await FirebaseFirestore.instance.collection('Images').doc(image.id).delete();
    } on FirebaseException catch (e) {
      throw e.message ?? 'Something went wrong while deleting image';
    } on SocketException catch (e) {
      throw e.message;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw e.toString();
    }
  }

}

