import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/abstract/base_data_table_controller.dart';
import 'package:ecommerce_admin_panel/data/repositories/category/category_repository.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class categoryController extends danBaseController<categoryModel> {
  static categoryController get instance => Get.find();

  final _categoryRepository = Get.put(categoryRepository());

  @override
  bool containsSearchQuery(categoryModel item, String query) {
    return item.name.toLowerCase().contains(query.toLowerCase());
  }

  @override
  Future<void> deleteItem(categoryModel item) async {
    await _categoryRepository.deleteCategory(item.id);
  }

  @override
  Future<List<categoryModel>> fetchItems() async {
    return await _categoryRepository.getAllCategories();
  }


  /// Sorting related code
  void sortByName(int sortColumnIndex, bool ascending) {
    sortByProperty(sortColumnIndex, ascending, (categoryModel category) => category.name.toLowerCase());
  }



  /// Video 44: clearly moved everything to a new abstract class #base_data_table_controller, the below was before the move.
  // RxBool isLoading = true.obs;
  // RxList<categoryModel> allItems = <categoryModel>[].obs;
  // RxList<categoryModel> filteredItems = <categoryModel>[].obs;
  // //// video 42-4:00 basically created a list of bools
  // RxList<bool> selectedRows = <bool>[].obs;
  //
  //
  // final searchTextController = TextEditingController();
  //
  // final _categoryRepository = Get.put(categoryRepository());
  //
  //
  // // sorting
  // RxInt sortColumnIndex = 1.obs;
  // RxBool sortAscending = true.obs;
  //
  // @override
  // void onInit() {
  //   super.onInit();
  //   fetchData();
  // }
  //
  //
  // void fetchData() async
  // {
  //   try {
  //     print('here');
  //     isLoading.value = true;
  //     List<categoryModel> fetchedItems = [];
  //     // if(allItems.isNotEmpty) {
  //     if(allItems.isEmpty) {
  //       print('here3');
  //       fetchedItems = await _categoryRepository.getAllCategories();
  //       print('here4');
  //     }
  //     print('here2');
  //
  //     allItems.assignAll(fetchedItems);
  //     filteredItems.assignAll(allItems);
  //     //// video 42-4:22 i believe this generates a list based on the number of items in allItems, then makes it all false as the function wants it
  //     selectedRows.assignAll(List.generate(allItems.length, (_) => false));
  //
  //
  //     isLoading.value = false;
  //   } catch (e) {
  //     isLoading.value = false;
  //     danLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
  //   }
  // }
  //
  // void sortByName(int columnIndex, bool ascending)
  // {
  //   sortColumnIndex.value = columnIndex;
  //   sortAscending.value = ascending;
  //
  //
  //   filteredItems.sort((a, b) {
  //     if (ascending) {
  //       return a.name.toLowerCase().compareTo(b.name.toLowerCase());
  //     } else {
  //       return b.name.toLowerCase().compareTo(a.name.toLowerCase());
  //     }
  //   });
  //
  // }
  //
  // searchQuery(String query)
  // {
  //   print(query);
  //   filteredItems.assignAll(
  //     allItems.where((item) => item.name.toLowerCase().contains(query.toLowerCase()))
  //   );
  // }
  //
  // confirmAndDeleteItem(categoryModel category)
  // {
  //
  //   // show a confirmation dialog
  //   Get.defaultDialog(
  //     title: 'Delete Item',
  //     content: Text('Are you sure you want to delete this item'),
  //     confirm: SizedBox(
  //       width: 60,
  //       child: ElevatedButton(
  //         onPressed: () async => await deleteOnConfirm(category),
  //         style: OutlinedButton.styleFrom(
  //           padding: EdgeInsets.symmetric(vertical: danSizes.buttonHeight / 2),
  //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(danSizes.buttonRadius * 5)),
  //         ),
  //         child: Text('Ok'),
  //       ),
  //     ),
  //     cancel: OutlinedButton(
  //       onPressed: ()=> Get.back(),
  //       style: OutlinedButton.styleFrom(
  //         padding: EdgeInsets.symmetric(vertical: danSizes.buttonHeight / 2),
  //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(danSizes.buttonRadius * 5)),
  //       ),
  //       child: Text('Cancel'),
  //     )
  //   );
  // }
  //
  // deleteOnConfirm(categoryModel category) async
  // {
  //   try {
  //     // Remove the confirmation dialog
  //     danFullScreenLoader.stopLoading();
  //
  //     // start the loader
  //     danFullScreenLoader.popUpCircular();
  //
  //
  //     // Delete Firestore Data
  //     await _categoryRepository.deleteCategory(category.id);
  //
  //     removeItemFromList(category);
  //     danFullScreenLoader.stopLoading();
  //     danLoaders.successSnackBar(title: 'Item Deleted', message: 'Your items has been Deleted');
  //   } catch (e) {
  //     danFullScreenLoader.stopLoading();
  //     danLoaders.errorSnackBar(title: 'Oh snap!', message: e.toString());
  //   }
  // }
  //
  //
  // // method for removing  an item from the lists
  // void removeItemFromList(categoryModel item)
  // {
  //   allItems.remove(item);
  //   filteredItems.remove(item);
  //   selectedRows.assignAll(List.generate(allItems.length, (index) => false)); // initialize selected Rows
  // }
  //
  // // method for adding an item from the lists
  // void addItemToList(categoryModel item)
  // {
  //   allItems.add(item);
  //   filteredItems.add(item);
  //   selectedRows.assignAll(List.generate(allItems.length, (index) => false)); // initialize selected Rows
  //
  //   filteredItems.refresh(); // refresh UI to reflect the changes
  // }
  //
  // // Method for updating an item in the lists.
  // void updateItemFromLists(categoryModel item)
  // {
  //   //// video 43: 32:00 this basically gets an item representing the model, then i loops through the list looking for a model that matches the item
  //   final itemIndex = allItems.indexWhere((i) => i == item);
  //   final filteredItemIndex = filteredItems.indexWhere((i) => i == item);
  //
  //   if(itemIndex != -1) allItems[itemIndex] = item;
  //   if(filteredItemIndex != -1) filteredItems[itemIndex] = item;
  //
  //   filteredItems.refresh();
  //
  // }

}