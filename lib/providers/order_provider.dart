import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/order.dart';

class OrderProvider extends ChangeNotifier {
  Order? _currentOrder;

  final List<Order> _orders = [];

  Order? get currentOrder => _currentOrder;

  List<Order> get orders => List.unmodifiable(_orders);

  void createOrder({
    required List<CartItem> items,
    required double totalAmount,
  }) {
    final now = DateTime.now();

    final orderId =
        "GM"
        "${now.year}"
        "${now.month.toString().padLeft(2, '0')}"
        "${now.day.toString().padLeft(2, '0')}"
        "${(_orders.length + 1).toString().padLeft(4, '0')}";

    final order = Order(
      orderId: orderId,
      orderDate: now,
      items: List<CartItem>.from(items),
      totalAmount: totalAmount,
      paymentStatus: "Paid",
      deliveryStatus: "Order Confirmed",
    );

    _currentOrder = order;

    _orders.insert(0, order);

    notifyListeners();
  }

  Order? getOrderById(String orderId) {
    try {
      return _orders.firstWhere(
        (order) => order.orderId == orderId,
      );
    } catch (_) {
      return null;
    }
  }

  void clearCurrentOrder() {
    _currentOrder = null;
    notifyListeners();
  }
}