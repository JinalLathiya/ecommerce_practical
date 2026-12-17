import 'cart_model.dart';

class OrderModel {
  final String orderId;
  final List<CartModel> items;
  final String customerName;
  final String address;
  final String phone;
  final double totalAmount;
  final DateTime orderDate;
  final String status;

  const OrderModel({
    required this.orderId,
    required this.items,
    required this.customerName,
    required this.address,
    required this.phone,
    required this.totalAmount,
    required this.orderDate,
    this.status = 'Placed',
  });

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'items': items.map((item) => item.toJson()).toList(),
      'customerName': customerName,
      'address': address,
      'phone': phone,
      'totalAmount': totalAmount,
      'orderDate': orderDate.toIso8601String(),
      'status': status,
    };
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['orderId'] ?? '',
      items: (json['items'] as List? ?? []).map((item) => CartModel.fromJson(Map<String, dynamic>.from(item))).toList(),
      customerName: json['customerName'] ?? '',
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      orderDate: DateTime.tryParse(json['orderDate'] ?? '') ?? DateTime.now(),
      status: json['status'] ?? 'Placed',
    );
  }
}
