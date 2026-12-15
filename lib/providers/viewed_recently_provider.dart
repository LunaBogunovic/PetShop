import 'package:flutter/material.dart';
import '../models/viewed_products.dart';

class ViewedProdProvider with ChangeNotifier {
  final Map<String, ViewedProdModel> _viewedProdItems = {};

  Map<String, ViewedProdModel> get getViewedProds => _viewedProdItems;

  List<ViewedProdModel> get latestFirst =>
      _viewedProdItems.values.toList().reversed.toList();

  void addViewedProd({required String productId}) {
    _viewedProdItems.remove(productId);
    _viewedProdItems[productId] =
        ViewedProdModel(viewedProdId: productId, productId: productId);
    if (_viewedProdItems.length > 20) {
      _viewedProdItems.remove(_viewedProdItems.keys.first);
    }
  }

  void clearViewed() {
    _viewedProdItems.clear();
    notifyListeners();
  }
}