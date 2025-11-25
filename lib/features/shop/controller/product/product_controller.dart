import 'package:ecommerce_admin_panel/data/abstract/base_data_table_controller.dart';
import 'package:ecommerce_admin_panel/data/repositories/product/product_repository.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class productController extends danBaseController<productModel> {
  static productController get instance => Get.find();

  final _productRepository = Get.put(productRepository());

  
  @override
  Future<List<productModel>> fetchItems() async
  {
    return await _productRepository.getAllProduct();
  }


  @override
  bool containsSearchQuery(productModel item, String query)
  {
    return item.title.toLowerCase().contains(query.toLowerCase()) ||
        item.brand!.name.toLowerCase().contains(query.toLowerCase()) ||
        item.stock.toString().contains(query) ||
        item.price.toString().contains(query);
  }


  @override
  Future<void> deleteItem(productModel item) async
  {
    await _productRepository.deleteProduct(item);
  }


  void sortByName(int sortColumnIndex, bool ascending)
  {
    sortByProperty(
      sortColumnIndex,
      ascending,
      (productModel product) => product.title.toLowerCase(),
    );
  }



  void sortByPrice(int sortColumnIndex, bool ascending)
  {
    sortByProperty(
      sortColumnIndex,
      ascending,
      (productModel product) => product.price,
    );
  }


  void sortByStock(int sortColumnIndex, bool ascending)
  {
    sortByProperty(
      sortColumnIndex,
      ascending,
      (productModel product) => product.stock,
    );
  }


  void sortBySoldItems(int sortColumnIndex, bool ascending)
  {
    sortByProperty(
      sortColumnIndex,
      ascending,
      (productModel product) => product.soldQuantity,
    );
  }


  String getProductPrice(productModel product)
  {
    if (product.productType == ProductType.single.toString() ||
        product.productVariations!.isEmpty) {
      return (product.salePrice > 0.0 ? product.salePrice : product.price)
          .toString();
    } else {
      double smallestPrice = double.infinity;
      double largestPrice = 0.0;

      //calculate the smallest and largest prices among variations
      for (var variation in product.productVariations!) {
        // Determine the price to consider (sale price if available, otherwise regular price)
        double priceToConsider = variation.salePrice > 0.0
            ? variation.salePrice
            : variation.price;

        // upddate smallest and largest prices
        if (priceToConsider < smallestPrice) {
          smallestPrice = priceToConsider;
        }

        if (priceToConsider > largestPrice) {
          largestPrice = priceToConsider;
        }
      }

      if (smallestPrice.isEqual(largestPrice)) {
        return largestPrice.toString();
      } else {
        // otherwise, return a price range
        return '$smallestPrice - \$$largestPrice';
      }
    }
  }


  // calculate discount percentage
  String? calculateSalePercentage(double originalPrice, double salePrice)
  {
    if (salePrice == null || salePrice <= 0.0) return null;
    if (originalPrice <= 6) return null;

    double percentage = ((originalPrice - salePrice) / originalPrice) * 100;
    return percentage.toStringAsFixed(0);
  }


  // calculate product stock
  String getProductStockTotal(productModel product)
  {
    return product.productType == ProductType.single.toString()
        ? product.stock.toString()
        : product.productVariations!.fold<int>(0, (previousValue, element) => previousValue + element.stock).toString();
  }


  // calculate product sold quantity
  String getProductSoldQuantity(productModel product)
  {
    return product.productType == ProductType.single.toString()
        ? product.soldQuantity.toString()
        : product.productVariations!.fold<int>(0, (previousValue, element) => previousValue + element.soldQuantity).toString();
  }


  // check product stock status
  String getProductStockStatus(productModel product)
  {
    return product.stock > 0 ? 'In Stock' : 'Out of Stock';
  }
}
