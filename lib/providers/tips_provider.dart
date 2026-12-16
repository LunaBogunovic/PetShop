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
  // --- ADMIN CRUD OPERACIJE ---
  void addTip(TipModel tip) {
    _tips.insert(0, tip);
    notifyListeners();
  }

  void updateTip(TipModel updated) {
    final index = _tips.indexWhere((t) => t.id == updated.id);
    if (index != -1) {
      _tips[index] = updated;
      notifyListeners();
    }
  }

  void deleteTip(String id) {
    _tips.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}