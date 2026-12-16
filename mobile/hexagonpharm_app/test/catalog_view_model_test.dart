import 'package:app/data/services/api_client.dart';
import 'package:app/ui/core/catalog_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_catalog.dart';

void main() {
  test('loads, searches in both languages and picks the lowest price', () async {
    final model = CatalogViewModel(fakeRepository());
    await model.load();
    expect(model.visibleProducts.length, 2);
    model.search('iron');
    expect(model.visibleProducts.single.id, 'iron');
    model.search('آيرون');
    expect(model.visibleProducts.single.id, 'iron');
    model.search('xyz');
    expect(model.visibleProducts, isEmpty);
    model.search('');
    expect(model.visibleProducts.last.lowestPrice, 20);
    expect(model.visibleProducts.last.sizes.first.label.en, '20 ml');
  });

  test('reports offline and server errors', () async {
    final offline = CatalogViewModel(fakeRepository(offline: true));
    await offline.load();
    expect(offline.error, ApiError.offline);

    final broken = CatalogViewModel(fakeRepository(status: 500));
    await broken.load();
    expect(broken.error, ApiError.server);
  });
}
