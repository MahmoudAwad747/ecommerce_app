import 'dart:convert';
import 'package:ecommerce_app/core/network/api_endpoints.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  
  Future<Product> getProductById(int id) async {
    final response = await http.get(Uri.parse(ApiEndpoints.productById(id)));

    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load product");
    }
  }

  Future<List<dynamic>> getProductsRaw() async {
    try {
      final response = await http.get(Uri.parse(ApiEndpoints.products));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Network error: $e");
    }
  }
  
}
