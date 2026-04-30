import 'package:flutter_riverpod/legacy.dart';
import '../models/cart_item.dart';
import '../../products/data/models/product_model.dart';

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void addToCart(Product product) {
    final index = state.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index >= 0) {
      state = [
        for (final item in state)
          if (item.product.id == product.id)
            item.increment()
          else
            item,
      ];
    } else {
      state = [...state, CartItem(product: product)];
    }
  }

  void increaseQuantity(Product product) {
    state = [
      for (final item in state)
        if (item.product.id == product.id)
          item.increment()
        else
          item,
    ];
  }

  void decreaseQuantity(Product product) {
    state = [
      for (final item in state)
        if (item.product.id == product.id && item.quantity > 1)
          item.decrement()
        else
          item,
    ];
  }

  void removeFromCart(Product product) {
    state = state
        .where((item) => item.product.id != product.id)
        .toList();
  }

  double get totalPrice =>
      state.fold(0, (sum, item) => sum + item.totalPrice);
}