import 'dart:convert';
import 'dart:io';

import '../models/product.dart';
import '../data/demo_products.dart';

class ProductService {
  // Raporda verilen eğitim amaçlı endpoint:
  // https://wantapi.com/products.php
  static const String endpoint = 'https://wantapi.com/products.php';

  Future<List<Product>> fetchProducts() async {
    try {
      final uri = Uri.parse(endpoint);
      final client = HttpClient();
      client.connectionTimeout = const Duration(seconds: 8);

      final request = await client.getUrl(uri);
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      final response = await request.close();

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException('HTTP ${response.statusCode}');
      }

      final body = await response.transform(utf8.decoder).join();
      final decoded = jsonDecode(body);

      // Bazı API'lar { products: [...] } döndürebilir
      final list = decoded is List
          ? decoded
          : (decoded is Map && decoded['products'] is List)
              ? decoded['products']
              : null;

      if (list is! List) {
        throw const FormatException('Beklenmeyen JSON formatı');
      }

      return list
          .whereType<Map>()
          .map((m) => Product.fromJson(Map<String, dynamic>.from(m)))
          .toList();
    } catch (_) {
      // İnternet / format / timeout vb. durumlarda yerel veriye düş
      return demoProducts;
    }
  }
}
