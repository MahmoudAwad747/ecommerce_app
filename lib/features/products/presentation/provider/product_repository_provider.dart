import 'package:ecommerce_app/core/network/api_service.dart';
import 'package:ecommerce_app/features/products/data/repositories/product_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

final productsRepositoryProvider = Provider<ProductRepository>((ref) {
  final api = ref.read(apiServiceProvider);
  return ProductRepository(api);
});