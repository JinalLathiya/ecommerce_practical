import 'dart:convert';

import 'package:ecommerce_practical/core/storage/preference_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/cart_model.dart';
import '../../../models/product_model.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartInitial());

  static const String _cartKey = 'cart_items';

  List<CartModel> _cartItems = [];

  // Load saved cart items
  void loadCart() {
    try {
      final savedCart = PreferenceService.getString(_cartKey);

      if (savedCart != null && savedCart.isNotEmpty) {
        final List<dynamic> decodedData = jsonDecode(savedCart);

        _cartItems = decodedData.map((item) => CartModel.fromJson(Map<String, dynamic>.from(item))).toList();
      }

      emit(CartUpdated(List.unmodifiable(_cartItems)));
    } catch (e) {
      emit(const CartError('Failed to load cart items'));
    }
  }

  // Add product to cart
  Future<void> addToCart(ProductModel product) async {
    final index = _cartItems.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      _cartItems[index] = _cartItems[index].copyWith(quantity: _cartItems[index].quantity + 1);
    } else {
      _cartItems.add(CartModel(product: product));
    }

    await _saveCart();
  }

  // Remove product from cart
  Future<void> removeFromCart(int productId) async {
    _cartItems.removeWhere((item) => item.product.id == productId);

    await _saveCart();
  }

  // Update product quantity
  Future<void> updateQuantity(int productId, int quantity) async {
    if (quantity <= 0) {
      await removeFromCart(productId);
      return;
    }

    final index = _cartItems.indexWhere((item) => item.product.id == productId);

    if (index != -1) {
      _cartItems[index] = _cartItems[index].copyWith(quantity: quantity);
    }

    await _saveCart();
  }

  // Clear entire cart
  Future<void> clearCart() async {
    _cartItems.clear();
    await PreferenceService.remove(_cartKey);
    emit(const CartUpdated([]));
  }

  // Save cart locally
  Future<void> _saveCart() async {
    final encodedData = jsonEncode(_cartItems.map((item) => item.toJson()).toList());

    await PreferenceService.saveString(_cartKey, encodedData);

    emit(CartUpdated(List.unmodifiable(_cartItems)));
  }
}
