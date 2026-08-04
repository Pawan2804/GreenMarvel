import 'package:flutter/material.dart';

import '../models/customer.dart';
import '../services/local_storage_service.dart';

class CustomerProvider extends ChangeNotifier {
  Customer? _customer;

  CustomerProvider() {
    loadCustomer();
  }

  /// Load customer from local storage
  Future<void> loadCustomer() async {
    _customer = await LocalStorageService.getCustomer();
    notifyListeners();
  }

  /// Returns the saved customer
  Customer? get customer => _customer;

  /// Check whether customer profile exists
  bool get hasCustomer => _customer != null;

  /// Save a new customer
  Future<void> saveCustomer(Customer customer) async {
    _customer = customer;

    await LocalStorageService.saveCustomer(customer);

    notifyListeners();
  }

  /// Update customer details
  Future<void> updateCustomer(Customer customer) async {
    _customer = customer;

    await LocalStorageService.saveCustomer(customer);

    notifyListeners();
  }

  /// Clear customer details
  Future<void> clearCustomer() async {
    _customer = null;

    await LocalStorageService.removeCustomer();

    notifyListeners();
  }

  /// Customer Information

  String get fullName => _customer?.fullName ?? "";

  String get mobileNumber => _customer?.mobileNumber ?? "";

  String get gender => _customer?.gender ?? "";

  String get dateOfBirth => _customer?.dateOfBirth ?? "";

  String get anniversary => _customer?.anniversary ?? "";

  /// Address Information

  String get addressType => _customer?.addressType ?? "";

  String get houseNo => _customer?.houseNo ?? "";

  String get apartment => _customer?.apartment ?? "";

  String get street => _customer?.street ?? "";

  String get area => _customer?.area ?? "";

  String get landmark => _customer?.landmark ?? "";

  String get pinCode => _customer?.pinCode ?? "";

  String get city => _customer?.city ?? "";

  String get state => _customer?.state ?? "";

  /// Complete formatted address
  String get fullAddress {
    if (_customer == null) return "";

    return "${_customer!.houseNo}, "
        "${_customer!.apartment.isNotEmpty ? "${_customer!.apartment}, " : ""}"
        "${_customer!.street}, "
        "${_customer!.area}, "
        "${_customer!.city} - ${_customer!.pinCode}, "
        "${_customer!.state}";
  }
}