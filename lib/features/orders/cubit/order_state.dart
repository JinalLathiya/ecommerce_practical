import 'package:equatable/equatable.dart';

import '../../../models/order_model.dart';

abstract class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object?> get props => [];
}

// Initial state
class OrderInitial extends OrderState {
  const OrderInitial();
}

// Loading orders
class OrderLoading extends OrderState {
  const OrderLoading();
}

// Orders loaded successfully
class OrderLoaded extends OrderState {
  final List<OrderModel> orders;

  const OrderLoaded(this.orders);

  @override
  List<Object?> get props => [orders];
}

// No orders available
class OrderEmpty extends OrderState {
  const OrderEmpty();
}

// Error while loading orders
class OrderError extends OrderState {
  final String message;

  const OrderError(this.message);

  @override
  List<Object?> get props => [message];
}
