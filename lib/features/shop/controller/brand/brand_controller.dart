import 'package:ecommerce_admin_panel/data/abstract/base_data_table_controller.dart';
import 'package:ecommerce_admin_panel/data/repositories/brand/brand_repository.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/category/category_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/brand_model.dart';
import 'package:get/get.dart';

class brandController extends danBaseController<brandModel> {
  static brandController get instance => Get.find();

  final _brandRepository = Get.put(brandRepository());
  final categoryControllerr = Get.put(categoryController());

  @override
  Future<List<brandModel>> fetchItems() async
  {
    // fetch brands
    final fetchedBrands = await _brandRepository.getAllBrands();

    // fetch brand categories Relational Data
    final fetchBrandCategories = await _brandRepository.getAllbrandCategories();

    // fetch all categories if data does not already exist
    if (categoryControllerr.allItems.isNotEmpty)
      await categoryControllerr.fetchItems();

    // loop all brands and fetch categories of each
    for (var brand in fetchedBrands) {
      // Extract categoryIds from the documnets
      List<String> categoryIds = fetchBrandCategories
          .where((brandCategory) => brandCategory.brandId == brand.id)
          .map((brandCategory) => brandCategory.categoryId)
          .toList();

      brand.brandCategories = categoryControllerr.allItems
          .where((category) => categoryIds.contains(category.id))
          .toList();
    }

    return fetchedBrands;
  }

  @override
  bool containsSearchQuery(brandModel item, String query) {
    return item.name.toLowerCase().contains(query.toLowerCase());
  }

  @override
  Future<void> deleteItem(brandModel item) async {
    await _brandRepository.deletedBrand(item);

  }

  void sortByName(int sortColumnIndex, bool ascending) {
    sortByProperty(sortColumnIndex, ascending, (brandModel b) => b.name.toLowerCase());
  }
}
