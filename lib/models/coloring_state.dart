import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class ColoringState extends ChangeNotifier {
  String? _currentPageAsset;
  Map<String, Color> _pathColors = {};
  Color _selectedColor = Colors.orange;
  
  // History for Undo/Redo
  final List<Map<String, Color>> _history = [];
  final List<Map<String, Color>> _redoStack = [];
  
  int _totalRegions = 0;
  bool _isFinished = false;
  
  List<String> _masterpieces = [];

  String? get currentPageAsset => _currentPageAsset;
  Color get selectedColor => _selectedColor;
  bool get canUndo => _history.isNotEmpty;
  bool get canRedo => _redoStack.isNotEmpty;
  bool get isFinished => _isFinished;
  List<String> get masterpieces => _masterpieces;

  ColoringState() {
    _loadMasterpieces();
  }

  Future<void> _loadMasterpieces() async {
    final prefs = await SharedPreferences.getInstance();
    _masterpieces = prefs.getStringList('masterpieces') ?? [];
    notifyListeners();
  }

  void setTotalRegions(int count) {
    _totalRegions = count;
    _checkFinished();
  }

  void selectPage(String assetPath) {
    _currentPageAsset = assetPath;
    _pathColors = {};
    _history.clear();
    _redoStack.clear();
    _isFinished = false;
    notifyListeners();
  }

  void setSelectedColor(Color color) {
    _selectedColor = color;
    notifyListeners();
  }

  void colorPath(String pathId) {
    // Save current state to history before changing
    _history.add(Map.from(_pathColors));
    _redoStack.clear();
    
    _pathColors[pathId] = _selectedColor;
    _checkFinished();
    notifyListeners();
  }

  void _checkFinished() {
    if (_totalRegions > 0 && _pathColors.length >= _totalRegions) {
      if (!_isFinished) {
        _isFinished = true;
        // Logic to trigger confetti will be in the UI
      }
    } else {
      _isFinished = false;
    }
  }

  void undo() {
    if (_history.isNotEmpty) {
      _redoStack.add(Map.from(_pathColors));
      _pathColors = _history.removeLast();
      _checkFinished();
      notifyListeners();
    }
  }

  void redo() {
    if (_redoStack.isNotEmpty) {
      _history.add(Map.from(_pathColors));
      _pathColors = _redoStack.removeLast();
      _checkFinished();
      notifyListeners();
    }
  }

  Color getPathColor(String pathId, Color defaultColor) {
    return _pathColors[pathId] ?? defaultColor;
  }

  void reset() {
    _history.add(Map.from(_pathColors));
    _redoStack.clear();
    _pathColors = {};
    _isFinished = false;
    notifyListeners();
  }

  Future<void> saveAsMasterpiece(String filePath) async {
    if (!_masterpieces.contains(filePath)) {
      _masterpieces.add(filePath);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('masterpieces', _masterpieces);
      notifyListeners();
    }
  }
}
