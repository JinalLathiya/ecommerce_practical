import 'package:ecommerce_practical/services/product_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/product_model.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductService _productService;

  List<ProductModel> _allProducts = [];
  List<String> _categories = [];

  String _selectedCategory = 'All';
  String _searchQuery = '';

  ProductCubit(this._productService) : super(const ProductInitial());

  // Fetch products and categories
  Future<void> fetchProducts() async {
    emit(const ProductLoading());

    try {
      final results = await Future.wait([_productService.getProducts(), _productService.getCategories()]);

      _allProducts = results[0] as List<ProductModel>;
      _categories = results[1] as List<String>;

      _selectedCategory = 'All';
      _searchQuery = '';

      _emitFilteredProducts();
    } catch (e) {
      emit(ProductError(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  // Filter products by category
  void filterByCategory(String category) {
    _selectedCategory = category;
    _emitFilteredProducts();
  }

  // Search products by title
  void searchProducts(String query) {
    _searchQuery = query.trim().toLowerCase();
    _emitFilteredProducts();
  }

  // Apply category and search filters
  void _emitFilteredProducts() {
    List<ProductModel> filteredProducts = List.from(_allProducts);

    if (_selectedCategory != 'All') {
      filteredProducts = filteredProducts.where((product) => product.category == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      filteredProducts = filteredProducts
          .where((product) => product.title.toLowerCase().contains(_searchQuery))
          .toList();
    }

    emit(
      ProductLoaded(
        products: filteredProducts,
        categories: ['All', ..._categories],
        selectedCategory: _selectedCategory,
      ),
    );
  }
}
