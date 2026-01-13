import 'package:flutter/foundation.dart';
import '../models/gallery_item.dart';
import '../services/database_service.dart';

enum GalleryFilter {
  all,
  favorites,
  withMusic,
  withLocation,
}

class GalleryProvider with ChangeNotifier {
  List<GalleryItem> _items = [];
  GalleryFilter _currentFilter = GalleryFilter.all;
  bool _isLoading = false;

  List<GalleryItem> get items {
    switch (_currentFilter) {
      case GalleryFilter.all:
        return _items;
      case GalleryFilter.favorites:
        return _items.where((item) => item.isFavorite).toList();
      case GalleryFilter.withMusic:
        return _items.where((item) => item.audioPath != null).toList();
      case GalleryFilter.withLocation:
        return _items
            .where((item) => item.latitude != null && item.longitude != null)
            .toList();
    }
  }

  GalleryFilter get currentFilter => _currentFilter;
  bool get isLoading => _isLoading;

  Future<void> loadGalleryItems() async {
    _isLoading = true;
    notifyListeners();

    try {
      _items = await DatabaseService.instance.getAllItems();
    } catch (e) {
      debugPrint('Error loading gallery items: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addItem(GalleryItem item) async {
    try {
      await DatabaseService.instance.createItem(item);
      _items.insert(0, item);
      notifyListeners();
    } catch (e) {
      debugPrint('Error adding item: $e');
      rethrow;
    }
  }

  Future<void> updateItem(GalleryItem item) async {
    try {
      await DatabaseService.instance.updateItem(item);
      final index = _items.indexWhere((i) => i.id == item.id);
      if (index != -1) {
        _items[index] = item;
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error updating item: $e');
      rethrow;
    }
  }

  Future<void> deleteItem(String id) async {
    try {
      await DatabaseService.instance.deleteItem(id);
      _items.removeWhere((item) => item.id == id);
      notifyListeners();
    } catch (e) {
      debugPrint('Error deleting item: $e');
      rethrow;
    }
  }

  Future<void> toggleFavorite(String id) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      final updatedItem = _items[index].copyWith(
        isFavorite: !_items[index].isFavorite,
      );
      await updateItem(updatedItem);
    }
  }

  void setFilter(GalleryFilter filter) {
    _currentFilter = filter;
    notifyListeners();
  }

  List<String> get allLabels {
    final labels = <String>{};
    for (var item in _items) {
      if (item.label != null && item.label!.isNotEmpty) {
        labels.add(item.label!);
      }
    }
    return labels.toList()..sort();
  }
}
