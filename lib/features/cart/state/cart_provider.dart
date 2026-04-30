import 'package:flutter_riverpod/legacy.dart';
import 'cart_notifier.dart';
import '../models/cart_item.dart';

final cartProvider =
    StateNotifierProvider<CartNotifier, List<CartItem>>(
  (ref) => CartNotifier(),
);