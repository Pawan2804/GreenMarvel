import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_colors.dart';
import '../providers/cart_provider.dart';
import '../providers/session_provider.dart';
import '../widgets/cart_item_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("Shopping Cart"),
        centerTitle: true,
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: "Home",
            icon: const Icon(Icons.home),
            onPressed: () {
              context.go('/');
            },
          ),
        ],
      ),

      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          double mrpTotal = 0;

          for (var item in cart.items) {
            mrpTotal +=
                item.product.mrp *
                item.quantity;
          }

          final sellingPrice =
              cart.totalAmount;
          final totalSavings =
              mrpTotal - sellingPrice;

          if (cart.items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons
                        .shopping_cart_outlined,
                    size: 90,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Your cart is empty",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Start adding products to continue shopping.",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding:
                      const EdgeInsets.only(
                    top: 10,
                  ),
                  itemCount:
                      cart.items.length,
                  itemBuilder:
                      (context, index) {
                    return CartItemCard(
                      item:
                          cart.items[index],
                    );
                  },
                ),
              ),

              Flexible(
  child: SingleChildScrollView(
    child: Container(
      padding:
          const EdgeInsets.all(
        20,
      ),
                decoration:
                    const BoxDecoration(
                  color: AppColors.white,
                  borderRadius:
                      BorderRadius.vertical(
                    top: Radius.circular(
                      24,
                    ),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.black12,
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    const Text(
                      "Order Summary",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    _summaryRow(
                      "MRP Total",
                      "₹${mrpTotal.toStringAsFixed(0)}",
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    _summaryRow(
                      "Selling Price",
                      "₹${sellingPrice.toStringAsFixed(0)}",
                    ),

                    const Divider(
                      height: 30,
                    ),

                    _summaryRow(
                      "🎉 Total Savings",
                      "₹${totalSavings.toStringAsFixed(0)}",
                      valueColor:
                          AppColors
                              .primaryGreen,
                      valueBold: true,
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    _summaryRow(
                      "Delivery Charges",
                      "FREE",
                      valueColor:
                          AppColors
                              .primaryGreen,
                      valueBold: true,
                    ),

                    const SizedBox(
                      height: 22,
                    ),

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      decoration:
                          BoxDecoration(
                        color: AppColors
                            .lightGreen,
                        borderRadius:
                            BorderRadius
                                .circular(
                          14,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,
                        children: [
                          const Text(
                            "Amount Payable",
                            style:
                                TextStyle(
                              fontSize:
                                  18,
                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),

                          Text(
                            "₹${sellingPrice.toStringAsFixed(0)}",
                            style:
                                const TextStyle(
                              color:
                                  AppColors
                                      .primaryGreen,
                              fontSize:
                                  24,
                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),
                        ],
                      ),
                    ),                    const SizedBox(height: 24),

                    const Row(
                      children: [
                        Icon(
                          Icons.verified,
                          color: AppColors.primaryGreen,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Quality Assured",
                          style: TextStyle(fontSize: 15),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Row(
                      children: [
                        Icon(
                          Icons.lock,
                          color: AppColors.primaryGreen,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Secure Payments",
                          style: TextStyle(fontSize: 15),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Row(
                      children: [
                        Icon(
                          Icons.local_shipping,
                          color: AppColors.primaryGreen,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Next Day Delivery",
                          style: TextStyle(fontSize: 15),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          final session =
                              Provider.of<SessionProvider>(
                            context,
                            listen: false,
                          );

                          if (session.isLoggedIn) {
                            context.go('/checkout');
                          } else {
                            context.go('/login?from=checkout');
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              AppColors.primaryGreen,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          "Continue to Checkout",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                   ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
        },
      ),
    );
  }

  Widget _summaryRow(
    String title,
    String value, {
    Color valueColor = Colors.black87,
    bool valueBold = false,
  }) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            color: valueColor,
            fontWeight: valueBold
                ? FontWeight.bold
                : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}