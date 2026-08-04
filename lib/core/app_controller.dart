import 'package:flutter/material.dart';

import '../providers/customer_provider.dart';
import '../providers/session_provider.dart';

enum AppDestination {
  login,
  profile,
  home,
  checkout,
  account,
  payment,
  orders,
}

class AppController {
  AppController._();

  /// Initializes the application.
  /// Loads all required local data before deciding navigation.
  static Future<AppDestination> initialize({
    required SessionProvider sessionProvider,
    required CustomerProvider customerProvider,
    required String requestedRoute,
  }) async {
    // Restore session
    await sessionProvider.loadSession();

    // Restore customer
    await customerProvider.loadCustomer();

    debugPrint("--------------------------------");
    debugPrint("PROJECT ANANTA APP CONTROLLER");
    debugPrint("--------------------------------");
    debugPrint("Logged In : ${sessionProvider.isLoggedIn}");
    debugPrint(
        "Customer : ${customerProvider.customer?.fullName ?? "Not Found"}");
    debugPrint("Requested : $requestedRoute");

    // User not logged in
// Allow browsing products without forcing login
if (!sessionProvider.isLoggedIn) {
  return AppDestination.home;
}

    // Logged in but profile not completed
    if (!customerProvider.hasCustomer) {
      return AppDestination.profile;
    }

    // Decide destination
    switch (requestedRoute) {
      case "/checkout":
        return AppDestination.checkout;

      case "/account":
        return AppDestination.account;

      case "/payment":
        return AppDestination.payment;

      case "/my-orders":
        return AppDestination.orders;

      default:
        return AppDestination.home;
    }
  }

  /// Called immediately after successful OTP verification.
  static Future<AppDestination> afterOtp({
    required CustomerProvider customerProvider,
    required String requestedRoute,
  }) async {
    await customerProvider.loadCustomer();

    if (!customerProvider.hasCustomer) {
      return AppDestination.profile;
    }

    switch (requestedRoute) {
      case "/checkout":
        return AppDestination.checkout;

      case "/account":
        return AppDestination.account;

      case "/payment":
        return AppDestination.payment;

      case "/my-orders":
        return AppDestination.orders;

      default:
        return AppDestination.home;
    }
  }

  /// Called after profile and address are completed.
  static AppDestination afterRegistration(
      String requestedRoute) {
    switch (requestedRoute) {
      case "/checkout":
        return AppDestination.checkout;

      case "/account":
        return AppDestination.account;

      case "/payment":
        return AppDestination.payment;

      case "/my-orders":
        return AppDestination.orders;

      default:
        return AppDestination.home;
    }
  }
}