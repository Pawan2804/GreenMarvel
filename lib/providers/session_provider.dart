import 'package:flutter/material.dart';

import '../services/local_storage_service.dart';

class SessionProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _profileCompleted = false;

  String _mobileNumber = "";

  //====================================
  // Navigation Flow
  //====================================

  bool _checkoutFlow = false;

  //====================================
  // Constructor
  //====================================

  SessionProvider() {
    loadSession();
  }

  //====================================
  // Load Saved Session
  //====================================

  Future<void> loadSession() async {
    _isLoggedIn =
        await LocalStorageService.getLoginStatus();

    _mobileNumber =
        await LocalStorageService.getMobileNumber();

    notifyListeners();
  }

  //====================================
  // Getters
  //====================================

  bool get isLoggedIn => _isLoggedIn;

  bool get profileCompleted => _profileCompleted;

  String get mobileNumber => _mobileNumber;

  bool get checkoutFlow => _checkoutFlow;

  //====================================
  // Save Mobile Number
  //====================================

  Future<void> setMobileNumber(
      String mobileNumber) async {
    _mobileNumber = mobileNumber;

    await LocalStorageService.saveMobileNumber(
      mobileNumber,
    );

    notifyListeners();
  }

  //====================================
  // Navigation Flow
  //====================================

  void setCheckoutFlow(bool value) {
    _checkoutFlow = value;
    notifyListeners();
  }

  //====================================
  // OTP Verified
  //====================================

  Future<void> markLoggedIn() async {
    _isLoggedIn = true;

    await LocalStorageService.saveLoginStatus(
      true,
    );

    notifyListeners();
  }

  //====================================
  // Profile Completed
  //====================================

  void markProfileCompleted() {
    _profileCompleted = true;
    notifyListeners();
  }

  //====================================
  // Logout
  //====================================

  Future<void> logout() async {
    _isLoggedIn = false;
    _profileCompleted = false;
    _checkoutFlow = false;

    await LocalStorageService.clearSession();

    notifyListeners();
  }

  //====================================
  // Reset Session
  //====================================

  Future<void> resetSession() async {
    _isLoggedIn = false;
    _profileCompleted = false;
    _checkoutFlow = false;

    await LocalStorageService.clearSession();

    notifyListeners();
  }
}