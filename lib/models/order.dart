import 'cart_item.dart';

class Order {
  final String orderId;
  final DateTime orderDate;
  final List<CartItem> items;
  final double totalAmount;
  final String paymentStatus;
  final String deliveryStatus;

  const Order({
    required this.orderId,
    required this.orderDate,
    required this.items,
    required this.totalAmount,
    required this.paymentStatus,
    required this.deliveryStatus,
  });

  Order copyWith({
    String? orderId,
    DateTime? orderDate,
    List<CartItem>? items,
    double? totalAmount,
    String? paymentStatus,
    String? deliveryStatus,
  }) {
    return Order(
      orderId: orderId ?? this.orderId,
      orderDate: orderDate ?? this.orderDate,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
    );
  }
}