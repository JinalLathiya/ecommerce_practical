import 'package:equatable/equatable.dart';

abstract class CheckoutState extends Equatable {
  const CheckoutState();

  @override
  List<Object?> get props => [];
}

// Initial state
class CheckoutInitial extends CheckoutState {
  const CheckoutInitial();
}

// While placing the order
class CheckoutLoading extends CheckoutState {
  const CheckoutLoading();
}

// Order placed successfully
class CheckoutSuccess extends CheckoutState {
  final String orderId;

  const CheckoutSuccess(this.orderId);

  @override
  List<Object?> get props => [orderId];
}

// If checkout fails
class CheckoutError extends CheckoutState {
  final String message;

  const CheckoutError(this.message);

  @override
  List<Object?> get props => [message];
}
