import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:web/helpers.dart';

class categoryRepository extends GetxController {
  static categoryRepository get instance => Get.find();

  // Firebase firestore instance
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Get all categories from the categories collection
  Future<List<categoryModel>> getAllCategories() async
  {
    try {
      final snapshot = await _db.collection('Categories').get();
      final result = snapshot.docs.map((doc) => categoryModel.fromSnapshot(doc)).toList();
      return result;
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:1a';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:1b';
    } catch (e) {
      throw 'Something went wrong category 1:1c';
    }
  }

  // Create a new category document in the 'Categories' collection
  Future<String> createCategory(categoryModel category) async
  {
    try {
      final data = await _db.collection('Categories').add(category.toJson());
      return data.id;
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:3a';
    } on FormatException catch (_) {
      throw 'Something went wrong category 1:3b';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:3c';
    } catch (e) {
      throw 'Something went wrong category 1:3d';
    }
  }


  Future<void> updateCategory(categoryModel category) async
  {
    try {
      /// would only update item with ID of 1 because i couldn't get the id from the category
      // await _db.collection('Categories').doc(category.id).update(category.toJson());
      print('here 1');
      await _db.collection('Categories').doc('1').update(category.toJson());
      print('here 2');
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

  // Delete an existing category document from the 'Categories' collection
  Future<void> deleteCategory(String categoryId) async
  {
    try {
      await _db.collection('Categories').doc(categoryId).delete();
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:2a';
    } on FormatException catch (_) {
      throw 'Something went wrong category 1:2b';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:2c';
    } catch (e) {
      throw 'Something went wrong category 1:2d';
    }
  }
}
