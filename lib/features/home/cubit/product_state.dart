
import 'package:equatable/equatable.dart';

import '../../../models/product_model.dart';

abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

// Initial state
class ProductInitial extends ProductState {
  const ProductInitial();
}

// Loading state
class ProductLoading extends ProductState {
  const ProductLoading();
}

// Products loaded successfully
class ProductLoaded extends ProductState {
  final List<ProductModel> products;
  final List<String> categories;
  final String selectedCategory;

  const ProductLoaded({
    required this.products,
    required this.categories,
    this.selectedCategory = 'All',
  });

  @override
  List<Object?> get props => [
    products,
    categories,
    selectedCategory,
  ];
}

// Error state
class ProductError extends ProductState {
  final String message;

  const ProductError(this.message);

  @override
  List<Object?> get props => [message];
}
