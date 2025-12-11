import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_model.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/create_product/widgets/categories_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../features/shop/models/category_model.dart';

class productRepository extends GetxController {
  static productRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  // create product
  Future<String> createProduct(productModel product) async
  {
    try {
      final result = await _db.collection('Products').add(product.toJson());
      return result.id;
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

  // create new product category
  Future<String> createProductCategory(
    productCategoryModel productCategory,
  ) async
  {
    try {
      final data = await _db.collection('ProductCategory').add(productCategory.toJson());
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


  Future<void> updateProduct(productModel product) async
  {
    try {
      await _db.collection('Products').doc(product.id).update(product.toJson());
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:1a';
    } on FormatException catch (e) {
      throw 'Something went wrong category 1:1a';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:1b';
    } catch (e) {
      throw 'Something went wrong category 1:1c';
    }
  }



  Future<void> updateProductSpecificValue(id, Map<String, dynamic> data) async
  {
    try {
      await _db.collection('Products').doc(id).update(data);
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:1a';
    } on FormatException catch (e) {
      throw 'Something went wrong category 1:1a';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:1b';
    } catch (e) {
      throw 'Something went wrong category 1:1c';
    }
  }


  Future<List<productModel>> getAllProduct() async
  {
    try {
      final snapshot = await _db.collection('Products').get();
      return snapshot.docs
          .map((querySnapshot) => productModel.fromSnapshot(querySnapshot))
          .toList();
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:1a';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:1b';
    } catch (e) {
      throw 'Something went wrong category 1:1ccc';
    }
  }

  // Get limited featured products
  Future<List<productCategoryModel>> getProductCategories(String productId) async
  {
    try {
      final snapshot = await _db.collection('ProductCategory').where('productId', isEqualTo: productId).get();
      return snapshot.docs.map((querySnapshot) => productCategoryModel.fromSnapshot(querySnapshot),).toList();
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:1a';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:1b';
    } catch (e) {
      throw 'Something went wrong category 1:1c';
    }
  }

  // Remove product category
  Future<void> removeProductCategory(String productId, String categoryId) async
  {
    try {
      final result = await _db.collection('ProductCategory').where('productId', isEqualTo: productId).where('categoryId', isEqualTo: categoryId).get();

      for (final doc in result.docs) {
        await doc.reference.delete();
      }
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:1a';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:1b';
    } catch (e) {
      throw 'Something went wrong category 1:1c';
    }
  }

  Future<void> deleteProduct(productModel product) async
  {
    try {
      await _db.runTransaction((transaction) async {
        final productRef = _db.collection('Products').doc(product.id);
        final productSnap = await transaction.get(productRef);

        if (!productSnap.exists) {
          throw Exception("Product not found");
        }

        // Fetch ProductCategories
        final productCategoriesSnapshot = await _db.collection('ProductCategory').where('productId', isEqualTo: product.id).get();
        final productCategories = productCategoriesSnapshot.docs.map((e) => productCategoryModel.fromSnapshot(e));

        if (productCategories.isNotEmpty) {
          for (var productCategory in productCategories) {
            transaction.delete(_db.collection('ProductCategory').doc(productCategory.productId),);
          }
        }

        transaction.delete(productRef);
       });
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
}
