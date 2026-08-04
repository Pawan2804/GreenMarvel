import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../models/product_catalog_arguments.dart';
import '../providers/cart_provider.dart';
import '../providers/session_provider.dart';
import '../services/product_service.dart';
import '../widgets/category_card.dart';
import '../widgets/home_banner.dart';
import '../widgets/pincode_card.dart';
import '../widgets/product_card.dart';
import '../widgets/product_search_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  late Future<List<Product>> _products;

  //==========================================
  // FEATURED PRODUCT SKUs
  //==========================================

  static const String _featuredToorDalSku =
      '25000018';

  @override
  void initState() {
    super.initState();

    _products = ProductService().loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  //==========================================
  // HOME SEARCH
  //==========================================

  void _performSearch(String value) {
    final searchText = value.trim();

    if (searchText.isEmpty) {
      return;
    }

    context.go(
      '/product-catalog/all',
      extra: ProductCatalogArguments(
        category: null,
        searchText: searchText,
      ),
    );
  }

  //==========================================
  // OPEN FEATURED PRODUCT
  //==========================================

  void _openFeaturedProduct(Product product) {
    context.go(
      '/product-catalog/all',
      extra: ProductCatalogArguments(
        category: null,
        searchText: product.name,
      ),
    );
  }

  //==========================================
  // ADD PRODUCT TO CART
  //==========================================

  void _addToCart(Product product) {
    final cart =
        Provider.of<CartProvider>(
      context,
      listen: false,
    );

    cart.addProduct(product);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            '${product.name} added to cart',
          ),
          duration: const Duration(
            seconds: 2,
          ),
        ),
      );
  }

  //==========================================
  // FIND PRODUCT BY SKU
  //==========================================

  Product? _findProductBySku(
    List<Product> products,
    String sku,
  ) {
    for (final product in products) {
      if (product.id == sku) {
        return product;
      }
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final session =
        Provider.of<SessionProvider>(context);

    return Scaffold(
      backgroundColor:
          const Color(0xFFF6F8F4),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              //==========================================
              // HEADER
              //==========================================

              Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor:
                        Colors.green,
                    child: Icon(
                      Icons.eco,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  const SizedBox(width: 14),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Green Marvels",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 2),

                        Text(
                          "Quality You Can Trust",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            fontWeight:
                                FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.notifications_none,
                    ),
                  ),

                  IconButton(
                    onPressed: () {
                      if (session.isLoggedIn) {
                        context.go(
                          '/account',
                        );
                      } else {
                        context.go(
                          '/login?from=home',
                        );
                      }
                    },
                    icon: Icon(
                      session.isLoggedIn
                          ? Icons.account_circle
                          : Icons.person_outline,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              //==========================================
              // PINCODE
              //==========================================

              const PincodeCard(),

              const SizedBox(height: 22),

              //==========================================
              // SEARCH
              //==========================================

              ProductSearchBar(
                controller:
                    _searchController,
                onChanged: (value) {
                  setState(() {});
                },
                onSubmitted:
                    _performSearch,
              ),

              const SizedBox(height: 24),

              //==========================================
              // HERO BANNER
              //==========================================

              const HomeBanner(),

              const SizedBox(height: 30),

              //==========================================
              // SHOP BY CATEGORY
              //==========================================

              const Text(
                "Shop by Category",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  CategoryCard(
                    emoji: "🌿",
                    title:
                        "Organic\nProducts",
                    onTap: () {
                      context.go(
                        '/product-catalog/organic',
                      );
                    },
                  ),

                  const SizedBox(width: 12),

                  CategoryCard(
                    emoji: "🌾",
                    title:
                        "Millet\nMeals",
                    onTap: () {
                      context.go(
                        '/product-catalog/millet',
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  CategoryCard(
                    emoji: "🫒",
                    title:
                        "Cold Pressed\nOils",
                    onTap: () {
                      context.go(
                        '/product-catalog/cold-pressed-oils',
                      );
                    },
                  ),

                  const SizedBox(width: 12),

                  CategoryCard(
                    emoji: "🥛",
                    title:
                        "Dairy\nProducts",
                    onTap: () {
                      context.go(
                        '/product-catalog/dairy',
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 30),

              //==========================================
              // FEATURED PRODUCTS
              //==========================================

              const Text(
                "Featured Products",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              FutureBuilder<List<Product>>(
                future: _products,
                builder:
                    (context, snapshot) {
                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Padding(
                      padding:
                          EdgeInsets.all(20),
                      child: Center(
                        child:
                            CircularProgressIndicator(),
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return const Text(
                      'Unable to load featured products.',
                    );
                  }

                  final products =
                      snapshot.data ?? [];

                  final toorDal =
                      _findProductBySku(
                    products,
                    _featuredToorDalSku,
                  );

                  return Column(
                    children: [
                      //==================================
                      // REAL CSV FEATURED PRODUCT
                      // SKU 25000018
                      //==================================

                      if (toorDal != null)
                        ProductCard(
                          emoji: "🌿",
                          productName:
                              toorDal.name,
                          weight:
                              toorDal.weight,
                          price:
                              '₹${toorDal.sellingPrice.toStringAsFixed(0)}',
                          mrp:
                              '₹${toorDal.mrp.toStringAsFixed(0)}',
                          onTap: () {
                            _openFeaturedProduct(
                              toorDal,
                            );
                          },
                          onAdd: () {
                            _addToCart(
                              toorDal,
                            );
                          },
                        ),

                      //==================================
                      // FUTURE PRODUCT PLACEHOLDERS
                      //==================================

                      const ProductCard(
                        emoji: "🫒",
                        productName:
                            "Wooden Cold Pressed Groundnut Oil",
                        weight:
                            "Product coming soon",
                        price: "₹420",
                        mrp: "₹480",
                      ),

                      const ProductCard(
                        emoji: "🥛",
                        productName:
                            "Amul Paneer",
                        weight:
                            "Product coming soon",
                        price: "₹95",
                        mrp: "₹100",
                      ),

                      const ProductCard(
                        emoji: "🌾",
                        productName:
                            "Millet Upma Mix",
                        weight:
                            "Product coming soon",
                        price: "₹140",
                        mrp: "₹160",
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}