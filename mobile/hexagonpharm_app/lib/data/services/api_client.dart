import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

enum ApiError { offline, server }

class ApiException implements Exception {
  const ApiException(this.error);
  final ApiError error;
}

/// The only class that makes HTTP calls.
class ApiClient {
  ApiClient({required this.baseUrl, required this.apiKey, http.Client? client})
      : _client = client ?? http.Client();

  final String baseUrl;
  final String apiKey;
  final http.Client _client;

  Future<List<dynamic>> getList(String path) async {
    final http.Response response;
    try {
      response = await _client.get(
        Uri.parse('$baseUrl/rest/v1/$path'),
        headers: {'apikey': apiKey},
      ).timeout(const Duration(seconds: 15));
    } on TimeoutException {
      throw const ApiException(ApiError.server);
    } catch (_) {
      // No network, DNS failure and the like.
      throw const ApiException(ApiError.offline);
    }
    if (response.statusCode != 200) throw const ApiException(ApiError.server);
    try {
      return jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>;
    } catch (_) {
      throw const ApiException(ApiError.server);
    }
  }
}
