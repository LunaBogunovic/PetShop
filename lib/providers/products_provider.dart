import 'package:flutter/material.dart';
import '../data/local_data.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';

class ProductsProvider with ChangeNotifier {
  List<CategoryModel> _categories = [];
  List<ProductModel> _products = [];
  bool _isLoading = false;

  List<CategoryModel> get categories => _categories;
  List<ProductModel> get products => _products;
  bool get isLoading => _isLoading;

  // SADA: lokalni podaci. KASNIJE: ovde ide poziv ka backendu.
  Future<void> fetchAll() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 300));
    _categories = LocalData.categories;
    _products = LocalData.products;

    _isLoading = false;
    notifyListeners();
  }

  ProductModel? findById(String id) {
    for (final p in _products) {
      if (p.id == id) return p;
    }
    return null;
  }

    List<ProductModel> latestProducts(int count) {
    return _products.reversed.take(count).toList();
  }

  CategoryModel? findCategory(String slug) {
    for (final c in _categories) {
      if (c.slug == slug) return c;
      for (final child in c.children) {
        if (child.slug == slug) return child;
      }
    }
    return null;
  }

  // proizvodi kategorije, a za glavnu kategoriju i svih njenih potkategorija
  List<ProductModel> findByCategory(String slug) {
    final cat = findCategory(slug);
    if (cat == null) return [];
    final slugs = {cat.slug, ...cat.children.map((c) => c.slug)};
    return _products.where((p) => slugs.contains(p.categorySlug)).toList();
  }

  List<ProductModel> filterByPetType(List<ProductModel> list, String? petType) {
    if (petType == null) return list;
    return list.where((p) => p.petTypes.contains(petType)).toList();
  }

  List<ProductModel> search(String text, {List<ProductModel>? from}) {
    final q = text.toLowerCase();
    return (from ?? _products)
        .where((p) => p.name.toLowerCase().contains(q))
        .toList();
  }
  // --- ADMIN CRUD OPERACIJE (kasnije se vezuju na REST API) ---
  void addProduct(ProductModel product) {
    _products.insert(0, product);
    notifyListeners();
  }

  void updateProduct(ProductModel updated) {
    final index = _products.indexWhere((p) => p.id == updated.id);
    if (index != -1) {
      _products[index] = updated;
      notifyListeners();
    }
  }

  void deleteProduct(String id) {
    _products.removeWhere((p) => p.id == id);
    notifyListeners();
  }
}