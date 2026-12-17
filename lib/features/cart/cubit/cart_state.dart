import 'package:equatable/equatable.dart';

import '../../../models/cart_model.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

// Initial cart state
class CartInitial extends CartState {
  const CartInitial();
}

// Cart updated successfully
class CartUpdated extends CartState {
  final List<CartModel> items;

  const CartUpdated(this.items);

  double get totalAmount {
    return items.fold(0.0, (total, item) => total + item.totalPrice);
  }

  int get totalItems {
    return items.fold(0, (total, item) => total + item.quantity);
  }

  @override
  List<Object?> get props => [items];
}

// Cart error
class CartError extends CartState {
  final String message;

  const CartError(this.message);

  @override
  List<Object?> get props => [message];
}
