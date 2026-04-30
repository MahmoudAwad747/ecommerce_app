import 'package:ecommerce_app/features/products/data/models/product_model.dart';

class CartItem {
  final Product product;
  final int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  CartItem copyWith({
    Product? product,
    int? quantity,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  double get totalPrice => product.price * quantity;

   CartItem increment() {
    return copyWith(quantity: quantity + 1);
  }

  CartItem decrement() {
    return copyWith(quantity: quantity > 1 ? quantity - 1 : 1);
  }
}