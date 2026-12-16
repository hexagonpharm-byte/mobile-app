import 'dart:convert';

import 'package:app/data/repositories/catalog_repository.dart';
import 'package:app/data/services/api_client.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

// Made-up test data; not real products or prices.
const _families = [
  {'id': 'nanobee', 'name_en': 'NanoBee', 'name_ar': 'نانو بي'},
];

const _products = [
  {
    'id': 'iron',
    'family': 'nanobee',
    'name_en': 'Test Iron',
    'name_ar': 'آيرون تجريبي',
    'featured': true,
    'product_sizes': [
      {'label_en': 'Box', 'label_ar': 'العلبة', 'price_egp': 10, 'sort_order': 1},
    ],
  },
  {
    'id': 'spray',
    'family': 'nanobee',
    'name_en': 'Test Spray',
    'name_ar': 'بخاخ تجريبي',
    'product_sizes': [
      {'label_en': '100 ml', 'label_ar': '100 مل', 'price_egp': 30, 'sort_order': 2},
      {'label_en': '20 ml', 'label_ar': '20 مل', 'price_egp': 20, 'sort_order': 1},
    ],
  },
];

CatalogRepository fakeRepository({int status = 200, bool offline = false}) {
  final client = MockClient((request) async {
    if (offline) throw http.ClientException('offline');
    final body =
        request.url.path.endsWith('families') ? _families : _products;
    return http.Response.bytes(utf8.encode(jsonEncode(body)), status);
  });
  return CatalogRepository(
    ApiClient(baseUrl: 'https://example.test', apiKey: 'test', client: client),
  );
}
