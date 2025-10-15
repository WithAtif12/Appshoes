
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/product/product_category.dart';
import '../model/user/product.dart';


class HomeController extends GetxController{
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  late CollectionReference productCollection;
late CollectionReference categoryCollection;

List<Product> products = [];
  List<ProductCategory> productCategories = [];
  List<Product> productShowInUI = [];


@override
Future<void> onInit()async{
  productCollection = firestore.collection('products');
  categoryCollection = firestore.collection('category');
  await fetchProducts();
  await fetchCategory();
  super.onInit();
}

  fetchProducts() async{
    try{
      QuerySnapshot productSnapshot = await productCollection.get();
      final List<Product> retrieveProducts = productSnapshot.docs.map((doc) =>
          Product.fromJson(doc.data() as Map<String, dynamic>)).toList();
      products.clear();
      products.assignAll(retrieveProducts);
      productShowInUI.assignAll(products);
      Get.snackbar('Success', 'Product fetch Successfully',colorText: Colors.green);
    }
    catch(e){
      Get.snackbar('Error', e.toString(),colorText: Colors.red);
    }finally{
      update();
    }
  }
  fetchCategory() async{
    try{
      QuerySnapshot categorySnapshot = await categoryCollection.get();
      final List<ProductCategory> retrieveCategories = categorySnapshot.docs.map((doc) =>
          ProductCategory.fromJson(doc.data() as Map<String, dynamic>)).toList();
      productCategories.clear();
      productCategories.assignAll(retrieveCategories);
    }
    catch(e){
      Get.snackbar('Error', e.toString(),colorText: Colors.red);
    }finally{
      update();
    }
  }

  filterByCategory(String category) {
  productShowInUI.clear();
  productShowInUI = products.where((product) => product.category == category).toList();
  update();
  }

  fetchByBrand(List<String> brands){
  if(brands.isEmpty){
    productShowInUI = products;
  } else{
    List<String> lowerCaseBrands = brands.map((brand) => brand.toLowerCase()).toList();
    productShowInUI = products.where((product) => lowerCaseBrands.contains(product.brand?.toLowerCase() ?? '')).toList();
  }
  update();
  }

  sortByPrice({required bool ascending}){
  List<Product> sortedProducts = List<Product>.from(productShowInUI);
  sortedProducts.sort((a,b) => ascending ? a.price!.compareTo(b.price!) : b.price!.compareTo(a.price!));
  productShowInUI = sortedProducts;
  update();
  }

}
