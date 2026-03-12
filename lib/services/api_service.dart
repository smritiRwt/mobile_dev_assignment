import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../utils/app_constants.dart';

class ApiService {
  static Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(
        Uri.parse('${AppConstants.apiBaseUrl}${AppConstants.productsEndpoint}'),
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(
        Duration(milliseconds: AppConstants.apiTimeout),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('${AppConstants.serverErrorMessage}: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('${AppConstants.networkErrorMessage}: $e');
    }
  }

  static Future<Product> fetchProductById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('${AppConstants.apiBaseUrl}${AppConstants.productEndpoint}/$id'),
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(
        Duration(milliseconds: AppConstants.apiTimeout),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Product.fromJson(jsonData);
      } else {
        throw Exception('${AppConstants.serverErrorMessage}: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('${AppConstants.networkErrorMessage}: $e');
    }
  }

  static Future<List<String>> fetchCategories() async {
    try {
      final response = await http.get(
        Uri.parse('${AppConstants.apiBaseUrl}${AppConstants.categoriesEndpoint}'),
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(
        Duration(milliseconds: AppConstants.apiTimeout),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((category) => category.toString()).toList();
      } else {
        throw Exception('${AppConstants.serverErrorMessage}: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('${AppConstants.networkErrorMessage}: $e');
    }
  }

  static Future<List<Product>> fetchProductsByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse('${AppConstants.apiBaseUrl}${AppConstants.productsEndpoint}/category/$category'),
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(
        Duration(milliseconds: AppConstants.apiTimeout),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('${AppConstants.serverErrorMessage}: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('${AppConstants.networkErrorMessage}: $e');
    }
  }
}
