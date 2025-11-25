import 'package:cloud_firestore/cloud_firestore.dart';


class bannerModel {
  String? id;
  String imageUrl;
  String targetScreen;
  bool active;


  bannerModel({
    this.id,
    required this.imageUrl,
    required this.targetScreen,
    required this.active,
  });

  // static function to create an empty user model
  static bannerModel empty() => bannerModel(imageUrl: '', targetScreen: '', active: false);


  // convert json to store in the DB
  /// parsing some values manually as i cant figure out how to get the other information
  Map<String, dynamic> toJson() {
    return {
      'ImageUrl': imageUrl,
      'TargetScreen': targetScreen,
      'Active': active,
    };
  }


  // convert firestore json and map on model
  factory bannerModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    if (document.data() != null) {
      final data = document.data()!;


      // Map JSON Record to the model
      return bannerModel(
        id: document.id,
        imageUrl: data['ImageUrl'] ?? '',
        targetScreen: data['TargetScreen'] ?? '',
        active: data['Active'] ?? '',
      );
    } else {
      return bannerModel.empty();
    }
  }
}