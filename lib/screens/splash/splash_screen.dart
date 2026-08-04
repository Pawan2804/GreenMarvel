import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../core/app_controller.dart';
import '../../core/navigation_service.dart';
import '../../providers/customer_provider.dart';
import '../../providers/session_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApplication();
  }

  Future<void> _initializeApplication() async {
    final sessionProvider = Provider.of<SessionProvider>(
      context,
      listen: false,
    );

    final customerProvider = Provider.of<CustomerProvider>(
      context,
      listen: false,
    );

    final destination = await AppController.initialize(
      sessionProvider: sessionProvider,
      customerProvider: customerProvider,
      requestedRoute: NavigationService.home,
    );

    if (!mounted) return;

    switch (destination) {
      case AppDestination.login:
        context.go(NavigationService.login);
        break;

      case AppDestination.profile:
        context.go(
          '${NavigationService.profile}?from=${NavigationService.home}',
        );
        break;

      case AppDestination.checkout:
        context.go(NavigationService.checkout);
        break;

      case AppDestination.account:
        context.go(NavigationService.account);
        break;

      case AppDestination.payment:
        context.go(NavigationService.payment);
        break;

      case AppDestination.orders:
        context.go(NavigationService.myOrders);
        break;

      case AppDestination.home:
      default:
        context.go(NavigationService.home);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryGreen,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(
                Icons.eco,
                color: Colors.white,
                size: 90,
              ),
              SizedBox(height: 20),
              Text(
                'Green Marvels',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Healthy Products for a Perfect Life',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                ),
              ),
              SizedBox(height: 50),
              CircularProgressIndicator(
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}