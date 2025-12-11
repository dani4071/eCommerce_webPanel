// import 'package:cloud_firestore/cloud_firestore.dart';
//
//
// class userModel {
//   String id;
//   final String name;
//   final String image;
//   final DateTime? formattedDate;
//
//
//   userModel({
//     required this.id,
//     required this.name,
//     required this.image,
//     this.formattedDate,
//   });
//
//   // static function to create an empty user model
//   static userModel empty() => userModel(id: '', name: '', image: '');
//
//
//   // convert json to store in the DB
//   /// parsing some values manually as i cant figure out how to get the other information
//   Map<String, dynamic> toJson() {
//     return {
//       'name': name,
//       'image': image,
//     };
//   }
//
//
//   // convert firestore json and map on model
//   factory userModel.fromSnapshot(
//       DocumentSnapshot<Map<String, dynamic>> document) {
//     if (document.data() != null) {
//       final data = document.data()!;
//
//
//       // Map JSON Record to the model
//       return userModel(
//         id: document.id,
//         name: data['name'] ?? '',
//         image: data['image'] ?? '',
//       );
//     } else {
//       return userModel.empty();
//     }
//   }
// }