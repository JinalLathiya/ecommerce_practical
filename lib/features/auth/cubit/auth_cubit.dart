import 'package:ecommerce_practical/core/storage/preference_services.dart';
import 'package:ecommerce_practical/services/auth_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService;

  AuthCubit(this._authService) : super(const AuthInitial());

  // Login
  Future<void> login({required String username, required String password}) async {
    emit(const AuthLoading());

    try {
      final token = await _authService.login(username: username, password: password);

      // Save authentication token
      await PreferenceService.saveString('auth_token', token);

      emit(AuthSuccess(token));
    } catch (e) {
      emit(AuthError(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  // Logout
  Future<void> logout() async {
    await PreferenceService.remove('auth_token');
    emit(const AuthInitial());
  }

  // Check login status
  void checkLoginStatus() {
    final token = PreferenceService.getString('auth_token');

    if (token != null && token.isNotEmpty) {
      emit(AuthSuccess(token));
    } else {
      emit(const AuthInitial());
    }
  }
}
