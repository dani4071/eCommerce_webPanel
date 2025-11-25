import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common/widgets/loaders/snackbar.dart';
import '../../utils/constants/sizes.dart';
import '../../utils/popups/full_screen_loader.dart';


abstract class danBaseController<T> extends GetxController {
  RxBool isLoading = false.obs;
  RxInt sortColumnIndex = 1.obs;
  RxBool sortAscending = true.obs;
  RxList<T> allItems = <T>[].obs;
  RxList<T> filteredItems = <T>[].obs;
  RxList<bool> selectedRows = <bool>[].obs;
  final searchTextController = TextEditingController();


  @override
  void onInit() {
    fetchData();
    super.onInit();
  }


  /// Abstract method to be implemented by subclasses for fetching items
  Future<List<T>> fetchItems();

  /// Abstract method to be implemented by subclasses for deleting an item
  Future<void> deleteItem(T item);

  /// Abstract method to be implemented by subclasses for checking if an item contains the search query
  bool containsSearchQuery(T item, String query);


  /// Common method for fetching data
  Future<void> fetchData() async
  {
    try {
      isLoading.value = true;
      List<T> fetchedItems = [];
      if(allItems.isEmpty) {
        fetchedItems = await fetchItems();
      }

      allItems.assignAll(fetchedItems);
      filteredItems.assignAll(allItems);
      selectedRows.assignAll(List.generate(allItems.length, (_) => false));

    } catch (e) {
      isLoading.value = false;
      danFullScreenLoader.stopLoading();
      danLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// common method for sorting items by a property
  void sortByProperty(int sortColumnIndex, bool ascending, Function(T) property)
  {
    sortAscending.value = ascending;
    this.sortColumnIndex.value = sortColumnIndex;
    filteredItems.sort((a, b) {
      if (ascending) {
        return property(a).compareTo(property(b));
      } else {
        return property(b).compareTo(property(a));
      }
    });

  }

  /// common method for searching based on a query
  void searchQuery(String query)
  {
    filteredItems.assignAll(
        allItems.where((item) => containsSearchQuery(item, query)),
    );
  }

  /// Common Method to Delete
  Future<void> confirmAndDeleteItem(T item) async
  {

    // show a confirmation dialog
    Get.defaultDialog(
        title: 'Delete Item',
        content: Text('Are you sure you want to delete this item'),
        confirm: SizedBox(
          width: 60,
          child: ElevatedButton(
            onPressed: () async => await deleteOnConfirm(item),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: danSizes.buttonHeight / 2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(danSizes.buttonRadius * 5)),
            ),
            child: Text('Ok'),
          ),
        ),
        cancel: OutlinedButton(
          onPressed: ()=> Get.back(),
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: danSizes.buttonHeight / 2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(danSizes.buttonRadius * 5)),
          ),
          child: Text('Cancel'),
        )
    );
  }

  Future<void> deleteOnConfirm(T item) async
  {
    try {
      // Remove the confirmation dialog
      danFullScreenLoader.stopLoading();

      // start the loader
      danFullScreenLoader.popUpCircular();


      // Delete Firestore Data
      await deleteItem(item);

      removeItemFromList(item);
      danFullScreenLoader.stopLoading();
      danLoaders.successSnackBar(title: 'Item Deleted', message: 'Your items has been Deleted');
    } catch (e) {
      danFullScreenLoader.stopLoading();
      danLoaders.errorSnackBar(title: 'Oh snap!', message: e.toString());
    }
  }


  /// method for removing  an item from the lists
  void removeItemFromList(T item)
  {
    allItems.remove(item);
    filteredItems.remove(item);
    selectedRows.assignAll(List.generate(allItems.length, (index) => false)); // initialize selected Rows
  }

  /// Method for adding an item from the lists
  void addItemToList(T item)
  {
    allItems.add(item);
    filteredItems.add(item);
    selectedRows.assignAll(List.generate(allItems.length, (index) => false)); // initialize selected Rows

    filteredItems.refresh(); // refresh UI to reflect the changes
  }

  /// Method for updating an item in the lists.
  void updateItemFromLists(T item)
  {
    //// video 43: 32:00 this basically gets an item representing the model, then i loops through the list looking for a model that matches the item
    final itemIndex = allItems.indexWhere((i) => i == item);
    final filteredItemIndex = filteredItems.indexWhere((i) => i == item);

    if(itemIndex != -1) allItems[itemIndex] = item;
    if(filteredItemIndex != -1) filteredItems[itemIndex] = item;

    filteredItems.refresh();

  }



}