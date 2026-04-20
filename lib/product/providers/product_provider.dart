import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:tests/product/data/data.dart';
import 'package:tests/product/models/product_model.dart';

class ProductProvider extends ChangeNotifier {
  ProductModel? _productsList;

  final List<Product> _cart = [];

  ProductModel? get productsList => _productsList;
  List<Product> get cart => _cart;

  ProductProvider() {
    _loadInitialData();
  }

  void _loadInitialData() {
    try {
      _productsList = ProductModel.fromJson(jsonDecode(jsonData));
    } catch (e) {
      print("Ошибка при парсинге: $e");
      _productsList = ProductModel(products: []);
    }
  }

  void addToCart(Product product) {
    _cart.add(product);
    notifyListeners(); 
  }
}
