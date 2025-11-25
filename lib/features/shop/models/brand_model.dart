import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/utils/formatters/formatter.dart';


class brandModel {
  String id;
  String name;
  String image;
  bool isFeatured;
  int? productCount;
  DateTime? createdAt;
  DateTime? updatedAt;

  // Not Mapped
  List<categoryModel>? brandCategories;


  brandModel({
    required this.id,
    required this.name,
    required this.image,
    this.isFeatured = false,
    this.productCount,
    this.createdAt,
    this.updatedAt,
    this.brandCategories,
  });

  // static function to create an empty user model
  static brandModel empty() => brandModel(id: '', name: '', image: '');

  String get formattedDate => danFormatter.formatDate(createdAt);


  String get formattedUpdatedAtDate => danFormatter.formatDate(createdAt);


  // convert json to store in the DB
  /// parsing some values manually as i cant figure out how to get the other information
  toJson() {
    return {
      'Id': id,
      'Name': name,
      'Image': image,
      'CreatedAt': createdAt,
      'IsFeatured': isFeatured,
      'ProductsCount': productCount = 0,
      'UpdatedAt': updatedAt = DateTime.now(),
    };
  }

  // convert fire-store json and map on model
  factory brandModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    if (document.data() != null) {
      final data = document.data()!;

      // Map JSON Record to the model
      return brandModel(
        id: document.id,
        name: data['Name'] ?? '',
        image: data['Image'] ?? '',
        productCount: data['ProductsCount'] ?? '',
        isFeatured: data['IsFeatured'] ?? false,
        createdAt: data.containsKey('CreatedAt') ? data['CreatedAt']?.toDate() : null,
        updatedAt: data.containsKey('UpdatedAt') ? data['UpdatedAt']?.toDate() : null,
      );
    } else {
      return brandModel.empty();
    }
  }


  factory brandModel.fromJson(Map<String, dynamic> document) {
    final data = document;
    if (data.isEmpty) return brandModel.empty();
    return brandModel(
      id: data['Id'] ?? '',
      name: data['Name'] ?? '',
      image: data['Image'] ?? '',
      isFeatured: data['IsFeatured'] ?? false,
      productCount: int.parse((data['ProductsCount'] ?? 0).toString()),
      createdAt: data.containsKey('CreatedAt') ? data['CreatedAt']?.toDate() : null,
      updatedAt: data.containsKey('UpdatedAt') ? data['UpdatedAt']?.toDate() : null,
    );
  }
}