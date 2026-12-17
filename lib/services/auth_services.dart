import 'package:ecommerce_practical/core/api/api_constants.dart';
import 'package:ecommerce_practical/core/api/dio_clients.dart';

import '../models/user_model.dart';

class AuthService {
  final DioClient _dioClient;

  AuthService(this._dioClient);

  // User login
  Future<String> login({required String username, required String password}) async {
    try {
      final response = await _dioClient.dio.post(
        ApiEndpoints.login,
        data: {'username': username, 'password': password},
      );

      final token = response.data['token'];

      if (token == null || token.toString().isEmpty) {
        throw Exception('Invalid login response');
      }

      return token.toString();
    } catch (e) {
      throw Exception('Login failed. Please check your credentials.');
    }
  }

  // Fetch user details
  Future<UserModel> getUserDetails(int userId) async {
    try {
      final response = await _dioClient.dio.get('/users/$userId');

      return UserModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch user details');
    }
  }
}
