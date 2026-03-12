import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/api_service.dart';

enum ProductStatus {
  initial,
  loading,
  success,
  error,
}

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  ProductStatus _status = ProductStatus.initial;
  String? _errorMessage;
  List<Product> _filteredProducts = [];
  String _selectedCategory = 'All';

  List<Product> get products => _products;
  ProductStatus get status => _status;
  String? get errorMessage => _errorMessage;
  List<Product> get filteredProducts => _filteredProducts;
  String get selectedCategory => _selectedCategory;

  ProductProvider() {
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    _setStatus(ProductStatus.loading);
    try {
      final products = await ApiService.fetchProducts();
      _products = products;
      _filteredProducts = products;
      _setStatus(ProductStatus.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setStatus(ProductStatus.error);
    }
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    if (category == 'All') {
      _filteredProducts = _products;
    } else {
      _filteredProducts = _products.where((product) => 
        product.category.toLowerCase() == category.toLowerCase()
      ).toList();
    }
    notifyListeners();
  }

  Product? getProductById(int id) {
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  void refresh() {
    fetchProducts();
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      _filteredProducts = _selectedCategory == 'All' 
        ? _products 
        : _products.where((product) => 
            product.category.toLowerCase() == _selectedCategory.toLowerCase()
          ).toList();
    } else {
      _filteredProducts = _products.where((product) =>
        product.title.toLowerCase().contains(query.toLowerCase()) ||
        product.description.toLowerCase().contains(query.toLowerCase()) ||
        product.category.toLowerCase().contains(query.toLowerCase())
      ).toList();
    }
    notifyListeners();
  }

  void _setStatus(ProductStatus status) {
    _status = status;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
