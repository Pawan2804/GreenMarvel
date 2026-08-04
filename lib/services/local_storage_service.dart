import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/customer.dart';

class LocalStorageService {
  //========================================
  // Login Status
  //========================================

  static const String _isLoggedInKey = 'isLoggedIn';

  static Future<void> saveLoginStatus(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, value);
  }

  static Future<bool> getLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  //========================================
  // Mobile Number
  //========================================

  static const String _mobileKey = 'mobileNumber';

  static Future<void> saveMobileNumber(
      String mobileNumber) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_mobileKey, mobileNumber);
  }

  static Future<String> getMobileNumber() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_mobileKey) ?? '';
  }

  //========================================
  // Customer Profile (Legacy)
  //========================================

  static const String _fullNameKey = 'fullName';
  static const String _genderKey = 'gender';
  static const String _dobKey = 'dateOfBirth';
  static const String _anniversaryKey = 'anniversary';

  static Future<void> saveCustomerProfile({
    required String fullName,
    required String gender,
    required String dateOfBirth,
    required String anniversary,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_fullNameKey, fullName);
    await prefs.setString(_genderKey, gender);
    await prefs.setString(_dobKey, dateOfBirth);
    await prefs.setString(
      _anniversaryKey,
      anniversary,
    );
  }

  static Future<Map<String, String>>
      getCustomerProfile() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      'fullName':
          prefs.getString(_fullNameKey) ?? '',
      'gender':
          prefs.getString(_genderKey) ?? '',
      'dateOfBirth':
          prefs.getString(_dobKey) ?? '',
      'anniversary':
          prefs.getString(_anniversaryKey) ?? '',
    };
  }

  //========================================
  // Address (Legacy)
  //========================================

  static const String _addressTypeKey =
      'addressType';
  static const String _houseNoKey = 'houseNo';
  static const String _apartmentKey =
      'apartment';
  static const String _streetKey = 'street';
  static const String _areaKey = 'area';
  static const String _landmarkKey =
      'landmark';
  static const String _pinCodeKey = 'pinCode';
  static const String _cityKey = 'city';
  static const String _stateKey = 'state';

  static Future<void> saveAddress({
    required String addressType,
    required String houseNo,
    required String apartment,
    required String street,
    required String area,
    required String landmark,
    required String pinCode,
    required String city,
    required String state,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
        _addressTypeKey, addressType);
    await prefs.setString(
        _houseNoKey, houseNo);
    await prefs.setString(
        _apartmentKey, apartment);
    await prefs.setString(
        _streetKey, street);
    await prefs.setString(
        _areaKey, area);
    await prefs.setString(
        _landmarkKey, landmark);
    await prefs.setString(
        _pinCodeKey, pinCode);
    await prefs.setString(
        _cityKey, city);
    await prefs.setString(
        _stateKey, state);
  }

  static Future<Map<String, String>>
      getAddress() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      'addressType':
          prefs.getString(_addressTypeKey) ?? '',
      'houseNo':
          prefs.getString(_houseNoKey) ?? '',
      'apartment':
          prefs.getString(_apartmentKey) ?? '',
      'street':
          prefs.getString(_streetKey) ?? '',
      'area':
          prefs.getString(_areaKey) ?? '',
      'landmark':
          prefs.getString(_landmarkKey) ?? '',
      'pinCode':
          prefs.getString(_pinCodeKey) ?? '',
      'city':
          prefs.getString(_cityKey) ?? '',
      'state':
          prefs.getString(_stateKey) ?? '',
    };
  }

  //========================================
  // Customer Object (Preferred)
  //========================================

  static const String _customerKey = 'customer';

  static Future<void> saveCustomer(
      Customer customer) async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString =
        jsonEncode(customer.toJson());

    await prefs.setString(
      _customerKey,
      jsonString,
    );
  }

  static Future<Customer?> getCustomer() async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString =
        prefs.getString(_customerKey);

    if (jsonString == null ||
        jsonString.isEmpty) {
      return null;
    }

    final jsonMap =
        jsonDecode(jsonString);

    return Customer.fromJson(jsonMap);
  }

  static Future<void> removeCustomer() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_customerKey);
  }

  //========================================
  // Clear Session Only
  //========================================

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_isLoggedInKey);
  }

  //========================================
  // Clear Everything
  //========================================

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();
  }
}