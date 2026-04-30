import 'package:ecommerce_app/features/products/presentation/provider/product_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';

class ProductsController extends StateNotifier<AsyncValue<List<Product>>> {
  final ProductRepository repository;

  ProductsController(this.repository) : super(const AsyncValue.loading()) {
    loadProducts();
  }

  Future<void> loadProducts() async {
    state = const AsyncValue.loading();

    try {
      final products = await repository.getProducts();
      state = AsyncValue.data(products);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final productsProvider =
    StateNotifierProvider<ProductsController, AsyncValue<List<Product>>>((ref) {
      final repo = ref.read(productsRepositoryProvider);
      return ProductsController(repo);
    });