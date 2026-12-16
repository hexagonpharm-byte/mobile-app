import '../models/catalog.dart';
import '../services/api_client.dart';

class CatalogRepository {
  CatalogRepository(this._api);
  final ApiClient _api;

  Future<Catalog> load() async {
    final results = await Future.wait([
      _api.getList('families?select=*&order=sort_order'),
      _api.getList('products?select=*,product_sizes(*)&order=sort_order'),
    ]);
    return Catalog(
      families: results[0]
          .map((e) => Family.fromJson(e as Map<String, dynamic>))
          .toList(),
      products: results[1]
          .map((e) => Product.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
