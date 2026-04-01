import 'package:flutter/material.dart';

class ColoringState extends ChangeNotifier {
  String? _currentPageAsset;
  Map<String, Color> _pathColors = {};
  Color _selectedColor = Colors.orange;

  String? get currentPageAsset => _currentPageAsset;
  Color get selectedColor => _selectedColor;

  void selectPage(String assetPath) {
    _currentPageAsset = assetPath;
    _pathColors = {};
    notifyListeners();
  }

  void setSelectedColor(Color color) {
    _selectedColor = color;
    notifyListeners();
  }

  void colorPath(String pathId) {
    _pathColors[pathId] = _selectedColor;
    notifyListeners();
  }

  Color getPathColor(String pathId, Color defaultColor) {
    return _pathColors[pathId] ?? defaultColor;
  }

  void reset() {
    _pathColors = {};
    notifyListeners();
  }
}
