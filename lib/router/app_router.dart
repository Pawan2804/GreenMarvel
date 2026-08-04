import 'package:go_router/go_router.dart';

import '../models/product_catalog_arguments.dart';

import '../screens/account/account_screen.dart';

// Admin
import '../screens/admin/admin_dashboard_screen.dart';
import '../screens/admin/admin_login_screen.dart';

import '../screens/auth/login_screen.dart';
import '../screens/auth/otp_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/checkout/checkout_screen.dart';
import '../screens/home_screen.dart';
import '../screens/order/my_orders_screen.dart';
import '../screens/order/order_details_screen.dart';
import '../screens/order/order_success_screen.dart';
import '../screens/payment/payment_screen.dart';
import '../screens/product_catalog_screen.dart';
import '../screens/profile/address_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/splash/splash_screen.dart';

final GoRouter appRouter = GoRouter(
  
  routes: [
    //==========================================
    // Splash
    //==========================================
    GoRoute(
      path: '/splash',
      builder: (context, state) =>
          const SplashScreen(),
    ),

    //==========================================
    // Home
    //==========================================
    GoRoute(
      path: '/',
      builder: (context, state) =>
          const HomeScreen(),
    ),

    //==========================================
    // Product Catalog
    //==========================================
    GoRoute(
      path: '/product-catalog/:category',
      builder: (context, state) {
        final category =
            state.pathParameters['category'];

        final extra = state.extra;

        // If ProductCatalogArguments were passed
        // directly from another screen, use them.
        if (extra is ProductCatalogArguments) {
          return ProductCatalogScreen(
            arguments: extra,
          );
        }

        // Normal category navigation.
        return ProductCatalogScreen(
          arguments: ProductCatalogArguments(
            category: category == 'all'
                ? null
                : category,
          ),
        );
      },
    ),

    //==========================================
    // Cart
    //==========================================
    GoRoute(
      path: '/cart',
      builder: (context, state) =>
          const CartScreen(),
    ),

    //==========================================
    // Login
    //==========================================
    GoRoute(
      path: '/login',
      builder: (context, state) {
        final from =
            state.uri.queryParameters['from'] ??
                'home';

        return LoginScreen(
          from: from,
        );
      },
    ),

    //==========================================
    // OTP
    //==========================================
    GoRoute(
      path: '/otp',
      builder: (context, state) {
        final from =
            state.uri.queryParameters['from'] ??
                'home';

        return OtpScreen(
          from: from,
        );
      },
    ),

    //==========================================
    // Profile
    //==========================================
    GoRoute(
      path: '/profile',
      builder: (context, state) {
        final from =
            state.uri.queryParameters['from'] ??
                'home';

        return ProfileScreen(
          from: from,
        );
      },
    ),

    //==========================================
    // Address
    //==========================================
    GoRoute(
      path: '/address',
      builder: (context, state) {
        final from =
            state.uri.queryParameters['from'] ??
                'home';

        return AddressScreen(
          from: from,
        );
      },
    ),

    //==========================================
    // Account
    //==========================================
    GoRoute(
      path: '/account',
      builder: (context, state) =>
          const AccountScreen(),
    ),

    //==========================================
    // My Orders
    //==========================================
    GoRoute(
      path: '/my-orders',
      builder: (context, state) =>
          const MyOrdersScreen(),
    ),

    //==========================================
    // Checkout
    //==========================================
    GoRoute(
      path: '/checkout',
      builder: (context, state) =>
          const CheckoutScreen(),
    ),

    //==========================================
    // Payment
    //==========================================
    GoRoute(
      path: '/payment',
      builder: (context, state) =>
          const PaymentScreen(),
    ),

    //==========================================
    // Order Success
    //==========================================
    GoRoute(
      path: '/order-success',
      builder: (context, state) =>
          const OrderSuccessScreen(),
    ),

    //==========================================
    // Order Details
    //==========================================
    GoRoute(
      path: '/order-details',
      builder: (context, state) =>
          const OrderDetailsScreen(),
    ),

    //==========================================
    // ADMIN LOGIN
    //==========================================
    GoRoute(
      path: '/admin',
      builder: (context, state) =>
          const AdminLoginScreen(),
    ),

    //==========================================
    // ADMIN DASHBOARD
    //==========================================
    GoRoute(
      path: '/admin/dashboard',
      builder: (context, state) =>
          const AdminDashboardScreen(),
    ),
  ],
);