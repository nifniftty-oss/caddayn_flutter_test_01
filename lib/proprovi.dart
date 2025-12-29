import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'promodels.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  Product? _selectedProduct;
  bool _isLoading = false;

  List<Product> get products => _products;
  Product? get selectedProduct => _selectedProduct;
  bool get isLoading => _isLoading;

  final Dio _dio = Dio();

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _dio.get('https://fakestoreapi.com/products');
      _products = (response.data as List).map((item) => Product.fromJson(item)).toList();
    } catch (e) {
      debugPrint("Error fetching list: $e");
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchProductDetails(int id) async {
    _isLoading = true;
    _selectedProduct = null;
    notifyListeners();
    try {
      final response = await _dio.get('https://fakestoreapi.com/products/$id');
      _selectedProduct = Product.fromJson(response.data);
    } catch (e) {
      debugPrint("Error fetching details: $e");
    }
    _isLoading = false;
    notifyListeners();
  }
}