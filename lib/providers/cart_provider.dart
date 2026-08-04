import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  /// Read-only list of cart items
  List<CartItem> get items => List.unmodifiable(_items);

  /// Total number of items in cart
  int get itemCount {
    return _items.fold(
      0,
      (sum, item) => sum + item.quantity,
    );
  }

  /// Total cart value (Selling Price)
  double get totalAmount {
    return _items.fold(
      0.0,
      (sum, item) => sum + item.totalPrice,
    );
  }

  /// Total MRP
  double get totalMrp {
    return _items.fold(
      0.0,
      (sum, item) =>
          sum + (item.product.mrp * item.quantity),
    );
  }

  /// Total Selling Price
  double get totalSellingPrice {
    return _items.fold(
      0.0,
      (sum, item) =>
          sum + (item.product.sellingPrice * item.quantity),
    );
  }

  /// Total Savings
  double get totalSavings {
    return totalMrp - totalSellingPrice;
  }

  /// Delivery Charges
  double get deliveryCharges {
    // Change this later if delivery charges apply.
    return 0.0;
  }

  /// Final Amount Payable
  double get amountPayable {
    return totalSellingPrice + deliveryCharges;
  }

  /// Add product to cart
  void addProduct(Product product) {
    final index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(
        CartItem(
          product: product,
          quantity: 1,
        ),
      );
    }

    notifyListeners();
  }

  /// Increase quantity
  void increaseQuantity(Product product) {
    final index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  /// Decrease quantity
  void decreaseQuantity(Product product) {
    final index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index == -1) return;

    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }

    notifyListeners();
  }

  /// Remove product completely
  void removeProduct(Product product) {
    _items.removeWhere(
      (item) => item.product.id == product.id,
    );

    notifyListeners();
  }

  /// Empty cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  /// Get quantity of a particular product
  int getQuantity(Product product) {
    final index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index == -1) {
      return 0;
    }

    return _items[index].quantity;
  }

  /// Check whether a product exists in the cart
  bool containsProduct(Product product) {
    return _items.any(
      (item) => item.product.id == product.id,
    );
  }
}