import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_admin_panel/features/shop/models/brand_category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/brand_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:web/helpers.dart';




class brandRepository extends GetxController {
  static brandRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Get all brands from the 'Brands' collection
  Future<List<brandModel>> getAllBrands() async
  {
    try {
      final snapShot = await _db.collection('Brands').get();
      final result = snapShot.docs
          .map((e) => brandModel.fromSnapshot(e))
          .toList();
      return result;
    } on FirebaseException catch (e) {
      throw e.message!;
    } on SocketException catch (e) {
      throw e.message;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw 'Something went wrong, Please try again.';
    }
  }


  // Get all brand category from the 'BrandCategory' collection
  Future<List<brandCategoryModel>> getAllbrandCategories() async
  {
    try {
      final brandCategoryQuery = await _db.collection('BrandCategory').get();
      final brandCategories = brandCategoryQuery.docs.map((doc) => brandCategoryModel.fromSnapshot(doc)).toList();
      return brandCategories;
    } on FirebaseException catch (e) {
      throw e.message!;
    } on SocketException catch (e) {
      throw e.message;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw 'Something went wrong, Please try again.';
    }
  }


  // get specific brand categories for a given brand ID
  Future<List<brandCategoryModel>> getCategoriesOfSpecificBrand(String brandId) async
  {
    try {
      final brandCategoryQuery = await _db.collection('BrandCategory').where('brandId', isEqualTo: brandId).get();
      final brandCategories = brandCategoryQuery.docs.map((doc) => brandCategoryModel.fromSnapshot(doc)).toList();
      return brandCategories;
    } on FirebaseException catch (e) {
      throw e.message!;
    } on SocketException catch (e) {
      throw e.message;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw 'Something went wrong, Please try again.';
    }
  }


  // Create a new brand document in the brands collection
  Future<String> createBrand(brandModel brand) async
  {
    try {
      final result = await _db.collection('Brands').add(brand.toJson());
      return result.id;
    } on FirebaseException catch (e) {
      throw e.message!;
    } on SocketException catch (e) {
      throw e.message;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw 'Something went wrong, Please try again.';
    }
  }


  // Create a new brand category document in the 'brandCategory' collection
  Future<String> createBrandCategory(brandCategoryModel brandCategory) async
  {
    try {
      final result = await _db.collection('BrandCategory').add(brandCategory.toJson());
      return result.id;
    } on FirebaseException catch (e) {
      throw e.message!;
    } on SocketException catch (e) {
      throw e.message;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw 'Something went wrong, Please try again.';
    }
  }


  // update an existing brand document in the brands collection
  Future<void> updateBrand(brandModel brand) async
  {
    try {
      await _db.collection('Brands').doc(brand.id).update(brand.toJson());
    }  on FirebaseException catch (e) {
      throw e.message!;
    } on FormatException catch (e) {
      throw e.message;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw 'Something went wrong, Please try again.';
    }
  }

  // Delete an existing brand document and its associated brand categories
  Future<void> deletedBrand(brandModel brand) async
  {
    try {
      await _db.runTransaction((transaction) async {
        final brandRef = _db.collection('Brands').doc(brand.id);
        final brandSnap = await transaction.get(brandRef);

        if(!brandSnap.exists) {
          throw Exception('Brand not found');
        }

        final brandCategoriesSnapshot = await _db.collection('BrandCategory').where('brandId', isEqualTo: brand.id).get();
        final brandCategories = brandCategoriesSnapshot.docs.map((e) => brandCategoryModel.fromSnapshot(e));

        if (brandCategories.isNotEmpty) {
          for (var brandCategory in brandCategories) {
            transaction.delete(_db.collection('BrandCategory').doc(brandCategory.id));
          }
        }

        transaction.delete(brandRef);
      });
    }  on FirebaseException catch (e) {
      throw e.message!;
    } on FormatException catch (e) {
      throw e.message;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw 'Something went wrong, Please try again.';
    }
  }



  // Delete a brand category document in the BrandCategory collection
  Future<void> deleteBrandCategory(String brandCategoryId) async
  {
    try {
      await _db.collection('BrandCategory').doc(brandCategoryId).delete();
    } on FirebaseException catch (e) {
      throw e.message!;
    } on FormatException catch (e) {
      throw e.message;
    } on PlatformException catch (e) {
      throw e.message!;
    } catch (e) {
      throw 'Something went wrong, Please try again.';
    }
  }

}
