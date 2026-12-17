import 'package:ecommerce_practical/core/api/dio_clients.dart';
import 'package:ecommerce_practical/shared/bottom_navigation_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/auth/cubit/auth_cubit.dart';
import '../features/auth/cubit/auth_state.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/cart/cubit/cart_cubit.dart';
import '../features/checkout/cubit/checkout_cubit.dart';
import '../features/home/cubit/product_cubit.dart';
import '../features/orders/cubit/order_cubit.dart';
import '../services/auth_services.dart';
import '../services/product_services.dart';
import 'app_routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dioClient = DioClient();

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(AuthService(dioClient))..checkLoginStatus()),
        BlocProvider(create: (_) => ProductCubit(ProductService(dioClient))),
        BlocProvider(create: (_) => CartCubit()..loadCart()),
        BlocProvider(create: (_) => CheckoutCubit()),
        BlocProvider(create: (_) => OrderCubit()),
      ],
      child: MaterialApp(
        title: 'NextGenBiz Store',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          scaffoldBackgroundColor: Colors.white,
        ),
        home: const AuthGate(),
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state is AuthSuccess) {
          return const BottomNavigationScreen();
        }

        if (state is AuthInitial || state is AuthLoading) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        return const LoginScreen();
      },
    );
  }
}
