import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/utils/formatters/formatter.dart';

import 'brand_model.dart';


class brandCategoryModel {
  String? id;
  final String brandId;
  final String categoryId;


  brandCategoryModel({
    this.id,
    required this.brandId,
    required this.categoryId,
  });


  // convert json to store in the DB
  /// parsing some values manually as i cant figure out how to get the other information
  toJson() {
    return {
      'brandId': brandId,
      'categoryId': categoryId,
    };
  }

  factory brandCategoryModel.fromSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;
    return brandCategoryModel(
      id: snapshot.id,
      brandId: data['brandId'] as String,
      categoryId: data['categoryId'] as String,
    );
  }



//   factory brandModel.fromJson(Map<String, dynamic> document) {
//     final data = document;
//     if (data.isEmpty) return brandModel.empty();
//     return brandModel(
//       id: data['Id'] ?? '',
//       name: data['Name'] ?? '',
//       image: data['Image'] ?? '',
//       isFeatured: data['IsFeatured'] ?? false,
//       productCount: int.parse((data['ProductsCount'] ?? 0).toString()),
//       createdAt: data.containsKey('CreatedAt') ? data['CreatedAt']?.toDate() : null,
//       updatedAt: data.containsKey('UpdatedAt') ? data['UpdatedAt']?.toDate() : null,
//     );
//   } else {
//     return brandModel.empty();
//   }
// }

}