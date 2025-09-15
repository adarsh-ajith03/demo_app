import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  List<String> _categories = [];
  String _selectedCategory = 'All';
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Product> get allProducts => _allProducts;
  List<Product> get filteredProducts => _filteredProducts;
  List<String> get categories => _categories;
  String get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Load all products and categories
  Future<void> loadProductsAndCategories() async {
    _setLoading(true);
    _clearError();

    try {
      // Load categories and products in parallel
      final categoriesFuture = ApiService.getCategories();
      final productsFuture = ApiService.getAllProducts();

      final results = await Future.wait([categoriesFuture, productsFuture]);
      
      _categories = ['All', ...results[0] as List<String>];
      _allProducts = results[1] as List<Product>;
      _filteredProducts = List.from(_allProducts);
      
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
    }
  }

  // Update a product and replace in lists
  Future<Product?> updateProduct(
    int productId, {
    required String title,
    required double price,
    required String description,
    required String category,
    required String image,
  }) async {
    _setLoading(true);
    _clearError();
    try {
      final updated = await ApiService.updateProduct(
        productId,
        title: title,
        price: price,
        description: description,
        category: category,
        image: image,
      );

      final int allIndex = _allProducts.indexWhere((p) => p.id == productId);
      if (allIndex != -1) {
        _allProducts[allIndex] = updated;
      }
      final int filteredIndex = _filteredProducts.indexWhere((p) => p.id == productId);
      if (filteredIndex != -1) {
        _filteredProducts[filteredIndex] = updated;
      }
      _setLoading(false);
      notifyListeners();
      return updated;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return null;
    }
  }

  // Delete a product by ID and update state
  Future<bool> deleteProduct(int productId) async {
    _setLoading(true);
    _clearError();
    try {
      await ApiService.deleteProduct(productId);
      _allProducts.removeWhere((p) => p.id == productId);
      _filteredProducts.removeWhere((p) => p.id == productId);
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  // Create a new product and refresh lists
  Future<Product?> addProduct({
    required String title,
    required double price,
    required String description,
    required String category,
    required String image,
  }) async {
    _setLoading(true);
    _clearError();
    try {
      final newProduct = await ApiService.createProduct(
        title: title,
        price: price,
        description: description,
        category: category,
        image: image,
      );
      // Optimistically add to local lists
      _allProducts = [newProduct, ..._allProducts];
      filterByCategory(_selectedCategory);
      _setLoading(false);
      return newProduct;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return null;
    }
  }

  // Filter products by category
  void filterByCategory(String category) {
    _selectedCategory = category;
    
    if (category == 'All') {
      _filteredProducts = List.from(_allProducts);
    } else {
      _filteredProducts = _allProducts
          .where((product) => product.category.toLowerCase() == category.toLowerCase())
          .toList();
    }
    
    notifyListeners();
  }

  // Search products by title
  void searchProducts(String query) {
    if (query.isEmpty) {
      filterByCategory(_selectedCategory);
    } else {
      _filteredProducts = _allProducts
          .where((product) =>
              product.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  // Get products by category from API
  Future<void> loadProductsByCategory(String category) async {
    if (category == 'All') {
      filterByCategory('All');
      return;
    }

    _setLoading(true);
    _clearError();

    try {
      final products = await ApiService.getProductsByCategory(category);
      _selectedCategory = category;
      _filteredProducts = products;
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
    }
  }

  // Helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  // Clear all data
  void clearData() {
    _allProducts.clear();
    _filteredProducts.clear();
    _categories.clear();
    _selectedCategory = 'All';
    _error = null;
    notifyListeners();
  }
} 