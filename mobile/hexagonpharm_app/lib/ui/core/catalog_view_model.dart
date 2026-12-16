import 'package:flutter/foundation.dart';

import '../../data/models/catalog.dart';
import '../../data/repositories/catalog_repository.dart';
import '../../data/services/api_client.dart';

/// Loading state of the catalog, plus the search text and family filter.
class CatalogViewModel extends ChangeNotifier {
  CatalogViewModel(this._repository);
  final CatalogRepository _repository;

  Catalog? catalog;
  ApiError? error;
  bool loading = false;
  String query = '';
  String? familyId;

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      catalog = await _repository.load();
    } on ApiException catch (e) {
      error = e.error;
    } catch (_) {
      error = ApiError.server;
    }
    loading = false;
    notifyListeners();
  }

  void search(String value) {
    query = value;
    notifyListeners();
  }

  void filter(String? id) {
    familyId = id;
    notifyListeners();
  }

  /// Search matches names, form and uses in both languages.
  List<Product> get visibleProducts {
    final all = catalog?.products ?? const <Product>[];
    final q = query.trim().toLowerCase();
    return all.where((p) {
      if (familyId != null && p.familyId != familyId) return false;
      if (q.isEmpty) return true;
      final family = catalog?.family(p.familyId);
      return [
        p.name.en, p.name.ar, p.form.en, p.form.ar,
        family?.name.en ?? '', family?.name.ar ?? '',
        ...p.usesEn, ...p.usesAr,
      ].join(' ').toLowerCase().contains(q);
    }).toList();
  }
}
