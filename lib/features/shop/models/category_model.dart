import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_admin_panel/utils/formatters/formatter.dart';


/// TODO: video 39. also maybe if you change the keys of whats being returned it might work

class categoryModel {
  String id;
  String name;
  String image;
  String parentId;
  bool isFeatured;
  DateTime? createdAt;
  DateTime? updatedAt;


  categoryModel({
    required this.id,
    required this.name,
    required this.image,
    this.isFeatured = false,
    this.parentId = '',
    this.createdAt,
    this.updatedAt,
  });

  String get formattedDate => danFormatter.formatDate(createdAt);
  String get formattedUpdatedAtDate => danFormatter.formatDate(updatedAt);

  // static function to create an empty user model
  static categoryModel empty() => categoryModel(id: '', name: '', image: '', isFeatured: false);


  // convert json to store in the DB
  /// parsing some values manually as i cant figure out how to get the other information
  toJson() {
    return {
      'Name': name,
      'Image': image,
      // 'ParentId': parentId,
      'ParentId': '1',
      'IsFeatured': isFeatured,
      'CreatedAt': createdAt,
      'UpdatedAt': updatedAt = DateTime.now(),
    };
  }


  // convert firestore json and map on model
  factory categoryModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    if (document.data() != null) {
      final data = document.data()!;


      // Map JSON Record to the model
      return categoryModel(
        id: document.id,
        name: data['Name'] ?? '',
        image: data['Image'] ?? '',
        parentId: data['ParentId'] ?? '',
        isFeatured: data['IsFeatured'] ?? false,
        createdAt: data.containsKey('CreatedAt') ? data['CreatedAt']?.toDate() : null,
        updatedAt: data.containsKey('UpdatedAt') ? data['UpdatedAt']?.toDate() : null,
      );
    } else {
      return categoryModel.empty();
    }
  }
}