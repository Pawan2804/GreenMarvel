import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

import 'providers/cart_provider.dart';
import 'providers/customer_provider.dart';
import 'providers/order_provider.dart';
import 'providers/session_provider.dart';
import 'router/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const GreenMarvelsApp());
}

class GreenMarvelsApp extends StatelessWidget {
  const GreenMarvelsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<CartProvider>(
          create: (_) => CartProvider(),
        ),

        ChangeNotifierProvider<CustomerProvider>(
          create: (_) => CustomerProvider(),
        ),

        ChangeNotifierProvider<SessionProvider>(
          create: (_) => SessionProvider(),
        ),

        ChangeNotifierProvider<OrderProvider>(
          create: (_) => OrderProvider(),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Green Marvels',
        theme: ThemeData(
          primarySwatch: Colors.green,
          useMaterial3: true,
        ),
        routerConfig: appRouter,
      ),
    );
  }
}