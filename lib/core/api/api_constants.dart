
class ApiEndpoints {
  static const String baseUrl = 'https://fakestoreapi.com';

  // Authentication
  static const String login = '/auth/login';

  // Products
  static const String products = '/products';
  static const String categories = '/products/categories';

  // Product Details
  static String productDetails(int id) => '/products/$id';

  // Category Products
  static String categoryProducts(String category) =>
      '/products/category/$category';
}
