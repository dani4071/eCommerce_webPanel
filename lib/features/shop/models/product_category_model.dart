import 'package:cloud_firestore/cloud_firestore.dart';

class productCategoryModel {
  final String categoryId;
  final String productId;

  productCategoryModel({required this.categoryId, required this.productId});


  Map<String, dynamic> toJson() {
    return {
      'categoryId': categoryId,
      'productId': productId,
    };
  }


  factory productCategoryModel.fromSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;
    return productCategoryModel(
      categoryId: data['categoryId'] as String,
      productId: data['productId'] as String,
    );
  }
}
