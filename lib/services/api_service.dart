import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://fakestoreapi.com';

  // Get all categories
  static Future<List<String>> getCategories() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/products/categories'));
      
      if (response.statusCode == 200) {
        final List<dynamic> categories = json.decode(response.body);
        return categories.cast<String>();
      } else {
        throw Exception('Failed to load categories');
      }
    } catch (e) {
      throw Exception('Error fetching categories: $e');
    }
  }

  // Get all products
  static Future<List<Product>> getAllProducts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/products'));
      
      if (response.statusCode == 200) {
        final List<dynamic> productsJson = json.decode(response.body);
        return productsJson.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      throw Exception('Error fetching products: $e');
    }
  }

  // Get products by category
  static Future<List<Product>> getProductsByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products/category/$category'),
      );
      
      if (response.statusCode == 200) {
        final List<dynamic> productsJson = json.decode(response.body);
        return productsJson.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load products for category: $category');
      }
    } catch (e) {
      throw Exception('Error fetching products for category $category: $e');
    }
  }

  // Get a single product by ID
  static Future<Product> getProductById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/products/$id'));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> productJson = json.decode(response.body);
        return Product.fromJson(productJson);
      } else {
        throw Exception('Failed to load product with ID: $id');
      }
    } catch (e) {
      throw Exception('Error fetching product with ID $id: $e');
    }
  }

  // Create a new product
  static Future<Product> createProduct({
    required String title,
    required double price,
    required String description,
    required String category,
    required String image,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/products'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'title': title,
          'price': price,
          'description': description,
          'image': image,
          'category': category,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> productJson = json.decode(response.body);
        // Some fake store responses might not include rating; default it
        productJson['rating'] = productJson['rating'] ?? {
          'rate': 0.0,
          'count': 0,
        };
        // Ensure numeric types are correct
        if (productJson['price'] is String) {
          productJson['price'] = double.tryParse(productJson['price']) ?? 0.0;
        }
        return Product.fromJson(productJson);
      } else {
        throw Exception('Failed to create product');
      }
    } catch (e) {
      throw Exception('Error creating product: $e');
    }
  }

  // Delete a product by ID
  static Future<void> deleteProduct(int id) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/products/$id'));
      if (response.statusCode == 200 || response.statusCode == 204) {
        return;
      } else {
        throw Exception('Failed to delete product with ID: $id');
      }
    } catch (e) {
      throw Exception('Error deleting product with ID $id: $e');
    }
  }

  // Update a product by ID
  static Future<Product> updateProduct(
    int id, {
    required String title,
    required double price,
    required String description,
    required String category,
    required String image,
  }) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/products/$id'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'title': title,
          'price': price,
          'description': description,
          'image': image,
          'category': category,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> productJson = json.decode(response.body);
        productJson['rating'] = productJson['rating'] ?? {
          'rate': 0.0,
          'count': 0,
        };
        if (productJson['price'] is String) {
          productJson['price'] = double.tryParse(productJson['price']) ?? 0.0;
        }
        return Product.fromJson(productJson);
      } else {
        throw Exception('Failed to update product with ID: $id');
      }
    } catch (e) {
      throw Exception('Error updating product with ID $id: $e');
    }
  }
} 