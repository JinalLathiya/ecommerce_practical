import 'package:ecommerce_practical/services/order_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/order_model.dart';
import 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(const OrderInitial());

  final OrderService _orderService = OrderService();

  List<OrderModel> _orders = [];

  // Load order history
  Future<void> loadOrders() async {
    emit(const OrderLoading());

    try {
      _orders = await _orderService.getOrders();

      if (_orders.isEmpty) {
        emit(const OrderEmpty());
      } else {
        emit(OrderLoaded(List.unmodifiable(_orders)));
      }
    } catch (e) {
      emit(const OrderError('Failed to load order history'));
    }
  }

  // Get a specific order by ID
  OrderModel? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((order) => order.orderId == orderId);
    } catch (e) {
      return null;
    }
  }

  // Clear order history
  Future<void> clearOrderHistory() async {
    try {
      await _orderService.clearOrders();
      _orders.clear();
      emit(const OrderEmpty());
    } catch (e) {
      emit(const OrderError('Failed to clear order history'));
    }
  }
}
