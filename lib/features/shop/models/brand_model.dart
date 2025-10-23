import 'package:cloud_firestore/cloud_firestore.dart';


class brandModel {
  String id;
  final String name;
  final String image;


  brandModel({
    required this.id,
    required this.name,
    required this.image,
  });

  // static function to create an empty user model
  static brandModel empty() => brandModel(id: '', name: '', image: '');


  // convert json to store in the DB
  /// parsing some values manually as i cant figure out how to get the other information
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': image,
    };
  }


  // convert firestore json and map on model
  factory brandModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    if (document.data() != null) {
      final data = document.data()!;


      // Map JSON Record to the model
      return brandModel(
        id: document.id,
        name: data['name'] ?? '',
        image: data['image'] ?? '',
      );
    } else {
      return brandModel.empty();
    }
  }
}