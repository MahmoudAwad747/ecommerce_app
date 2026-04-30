import 'package:ecommerce_app/core/network/api_service.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';

class ProductRepository {
  final ApiService api;

  ProductRepository(this.api);

  Future<List<Product>> getProducts() async {
    try {
      final data = await api.getProductsRaw();

      return data.map((e) => Product.fromJson(e)).toList();
    } catch (e) {
      throw Exception("Repository error: $e");
    }
  }
}
