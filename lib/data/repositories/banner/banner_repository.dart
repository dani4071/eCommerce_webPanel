import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_admin_panel/features/shop/models/banner_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';


class bannerRepository extends GetxController {
  static bannerRepository get instnace => Get.find();


  // firebase firestore instance
  final _db = FirebaseFirestore.instance;


  // Get all banners from firestore
  Future<List<bannerModel>> getAllBanners() async
  {
    try {
      final snapshot = await _db.collection('Banners').get();
      final result = snapshot.docs.map((e) => bannerModel.fromSnapshot(e)).toList();
      return result;
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:4a';
    } on FormatException catch (_) {
      throw 'Something went wrong category 1:4b';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:4c';
    } catch (e) {
      throw 'Something went wrong category 1:4d $e';
    }
  }


  // Create a new banner in firestore
  Future<String> createBanner(bannerModel banner) async
  {
    try {
      final result = await _db.collection('Banners').add(banner.toJson());
      return result.id;
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:4a';
    } on FormatException catch (_) {
      throw 'Something went wrong category 1:4b';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:4c';
    } catch (e) {
      throw 'Something went wrong category 1:4d $e';
    }
  }

  // Update banner
  Future<void> updateBanner(bannerModel banner) async
  {
    try {
      await _db.collection('Banners').doc(banner.id).update(banner.toJson());
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:4a';
    } on FormatException catch (_) {
      throw 'Something went wrong category 1:4b';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:4c';
    } catch (e) {
      throw 'Something went wrong category 1:4d $e';
    }
  }


  // Delete a banner from firestore
  Future<void> deleteBanner(String bannerId) async
  {
    try {
      await _db.collection('Banners').doc(bannerId).delete();
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:4a';
    } on FormatException catch (_) {
      throw 'Something went wrong category 1:4b';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:4c';
    } catch (e) {
      throw 'Something went wrong category 1:4d $e';
    }
  }
}