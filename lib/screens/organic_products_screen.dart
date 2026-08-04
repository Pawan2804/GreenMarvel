import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../services/product_service.dart';
import '../services/search_service.dart';
import '../widgets/product_search_bar.dart';
import '../widgets/product_tile.dart';

class OrganicProductsScreen extends StatefulWidget {
  const OrganicProductsScreen({super.key});

  @override
  State<OrganicProductsScreen> createState() =>
      _OrganicProductsScreenState();
}

class _OrganicProductsScreenState
    extends State<OrganicProductsScreen> {
  late Future<List<Product>> products;

  final TextEditingController _searchController =
      TextEditingController();

  String _searchText = "";

  @override
  void initState() {
    super.initState();

    final service = ProductService();
    products = service.loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Product> _filterProducts(List<Product> allProducts) {
  return SearchService.filterProducts(
    products: allProducts,
    searchText: _searchText,
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F4),

      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("Organic Products"),

        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      context.go('/cart');
                    },
                  ),

                  if (cart.itemCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          cart.itemCount.toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),

          const SizedBox(width: 8),
        ],
      ),

      body: FutureBuilder<List<Product>>(
        future: products,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          final allProducts = snapshot.data!;

          final filteredProducts =
              _filterProducts(allProducts);

          return Column(
            children: [

              //===============================
              // SEARCH BAR
              //===============================

              Padding(
  padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
  child: ProductSearchBar(
    controller: _searchController,
    onChanged: (value) {
      setState(() {
        _searchText = value;
      });
    },
  ),
),

              Padding(
                padding: const EdgeInsets.only(
                  left: 12,
                  right: 12,
                  bottom: 8,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Showing ${filteredProducts.length} of ${allProducts.length} Products",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ),

              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: filteredProducts.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    mainAxisExtent: 320,
                  ),
                  itemBuilder: (context, index) {
                    return ProductTile(
                      product: filteredProducts[index],
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}