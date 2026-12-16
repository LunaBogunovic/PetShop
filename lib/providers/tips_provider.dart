import 'package:flutter/material.dart';
import '../data/local_tips.dart';
import '../models/tip_model.dart';

class TipsProvider with ChangeNotifier {
  List<TipModel> _tips = [];
  bool _isLoading = false;

  List<TipModel> get tips => _tips;
  bool get isLoading => _isLoading;

  Future<void> fetchAll() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 200));
    _tips = LocalTips.tips;
    _isLoading = false;
    notifyListeners();
  }

  List<TipModel> latest(int count) => _tips.take(count).toList();
}