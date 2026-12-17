import 'package:ecommerce_practical/core/storage/preference_services.dart';
import 'package:ecommerce_practical/services/order_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/cart_model.dart';
import '../../../models/order_model.dart';
import 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit() : super(const CheckoutInitial());

  // Place order
  Future<void> placeOrder({
    required List<CartModel> items,
    required String customerName,
    required String address,
    required String phone,
    required double totalAmount,
  }) async {
    if (items.isEmpty) {
      emit(const CheckoutError('Your cart is empty'));
      return;
    }

    if (customerName.trim().isEmpty || address.trim().isEmpty || phone.trim().isEmpty) {
      emit(const CheckoutError('Please fill in all shipping details'));
      return;
    }

    emit(const CheckoutLoading());

    try {
      // Save shipping details locally
      await PreferenceService.saveString('shipping_name', customerName.trim());

      await PreferenceService.saveString('shipping_address', address.trim());

      await PreferenceService.saveString('shipping_phone', phone.trim());

      // Create order
      final order = OrderModel(
        orderId: DateTime.now().millisecondsSinceEpoch.toString(),
        items: items,
        customerName: customerName.trim(),
        address: address.trim(),
        phone: phone.trim(),
        totalAmount: totalAmount,
        orderDate: DateTime.now(),
      );

      // Save order locally
      await OrderService().saveOrder(order);

      emit(CheckoutSuccess(order.orderId));
    } catch (e) {
      emit(const CheckoutError('Failed to place order. Please try again.'));
    }
  }
}
