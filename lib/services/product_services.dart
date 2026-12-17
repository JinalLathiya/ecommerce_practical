import 'package:ecommerce_practical/core/api/api_constants.dart';
import 'package:ecommerce_practical/core/api/dio_clients.dart';

import '../models/product_model.dart';

class ProductService {
  final DioClient _dioClient;

  ProductService(this._dioClient);

  // Fetch all products
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _dioClient.dio.get(ApiEndpoints.products);

      return (response.data as List).map((item) => ProductModel.fromJson(item)).toList();
    } catch (e) {
      throw Exception('Failed to fetch products');
    }
  }

  // Fetch all categories
  Future<List<String>> getCategories() async {
    try {
      final response = await _dioClient.dio.get(ApiEndpoints.categories);

      return List<String>.from(response.data);
    } catch (e) {
      throw Exception('Failed to fetch categories');
    }
  }

  // Fetch products by category
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      final response = await _dioClient.dio.get(ApiEndpoints.categoryProducts(category));

      return (response.data as List).map((item) => ProductModel.fromJson(item)).toList();
    } catch (e) {
      throw Exception('Failed to fetch category products');
    }
  }

  // Fetch product details by ID
  Future<ProductModel> getProductDetails(int id) async {
    try {
      final response = await _dioClient.dio.get(ApiEndpoints.productDetails(id));

      return ProductModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch product details');
    }
  }
}
