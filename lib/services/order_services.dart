import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/order_model.dart';

class OrderService {
  static const String _ordersKey = 'orders';

  // Save a new order
  Future<void> saveOrder(OrderModel order) async {
    final prefs = await SharedPreferences.getInstance();

    final orders = await getOrders();

    orders.insert(0, order);

    final orderList = orders.map((item) => item.toJson()).toList();

    await prefs.setString(_ordersKey, jsonEncode(orderList));
  }

  // Get all orders
  Future<List<OrderModel>> getOrders() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(_ordersKey);

    if (data == null || data.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> decodedData = jsonDecode(data);

      return decodedData.map((item) => OrderModel.fromJson(Map<String, dynamic>.from(item))).toList();
    } catch (e) {
      return [];
    }
  }

  // Clear order history
  Future<void> clearOrders() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_ordersKey);
  }
}
