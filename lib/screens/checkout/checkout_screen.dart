import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../providers/cart_provider.dart';
import '../../providers/customer_provider.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final customer = Provider.of<CustomerProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        title: const Text("Order Summary"),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            tooltip: "Home",
            onPressed: () {
              context.go('/');
            },
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [

                //----------------------------------
                // Delivery Address
                //----------------------------------

                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Row(
                          children: [

                            const Icon(
                              Icons.location_on,
                              color: Colors.green,
                            ),

                            const SizedBox(width: 8),

                            const Expanded(
                              child: Text(
                                "Delivery Address",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            TextButton(
                              onPressed: () {
                                context.go('/address');
                              },
                              child: const Text("Change"),
                            ),
                          ],
                        ),

                        const Divider(),

                        Text(
                          customer.fullName.isEmpty
                              ? "Customer Name"
                              : customer.fullName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          customer.addressType.isEmpty
                              ? "Home"
                              : customer.addressType,
                        ),

                        const SizedBox(height: 6),

                        Text(
                          customer.fullAddress.isEmpty
                              ? "No address available"
                              : customer.fullAddress,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                //----------------------------------
                // Products
                //----------------------------------

                const Text(
                  "Products",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                ...cart.items.map(
                  (item) => Card(
                    elevation: 2,
                    margin:
                        const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding:
                          const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          ClipRRect(
                            borderRadius:
                                BorderRadius.circular(8),
                            child: Image.asset(
                              item.product.image,
                              width: 75,
                              height: 75,
                              fit: BoxFit.cover,
                              errorBuilder: (
                                context,
                                error,
                                stackTrace,
                              ) {
                                return Container(
                                  width: 75,
                                  height: 75,
                                  color:
                                      Colors.green.shade50,
                                  child: const Icon(
                                    Icons.shopping_bag,
                                    color: Colors.green,
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [

                                Text(
                                  item.product.brand,
                                  style:
                                      const TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  item.product.name,
                                  style:
                                      const TextStyle(
                                    fontWeight:
                                        FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                Text(item.product.weight),

                                const SizedBox(height: 10),

                                Row(
                                  children: [

                                    Text(
                                      "Qty : ${item.quantity}",
                                      style:
                                          const TextStyle(
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),

                                    const Spacer(),

                                    Text(
                                      "₹ ${(item.product.sellingPrice * item.quantity).toStringAsFixed(0)}",
                                      style:
                                          const TextStyle(
                                        color: Colors.green,
                                        fontWeight:
                                            FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),                const SizedBox(height: 20),

                //----------------------------------
                // Order Summary
                //----------------------------------

                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [
                        buildSummaryRow(
                          "MRP Total",
                          "₹ ${cart.totalMrp.toStringAsFixed(0)}",
                        ),

                        const SizedBox(height: 10),

                        buildSummaryRow(
                          "Selling Price",
                          "₹ ${cart.totalSellingPrice.toStringAsFixed(0)}",
                        ),

                        const SizedBox(height: 10),

                        buildSummaryRow(
                          "You Save",
                          "₹ ${cart.totalSavings.toStringAsFixed(0)}",
                          valueColor: Colors.green,
                        ),

                        const SizedBox(height: 10),

                        buildSummaryRow(
                          "Delivery Charges",
                          cart.deliveryCharges == 0
                              ? "FREE"
                              : "₹ ${cart.deliveryCharges.toStringAsFixed(0)}",
                          valueColor: Colors.green,
                        ),

                        const Divider(
                          height: 30,
                          thickness: 1,
                        ),

                        buildSummaryRow(
                          "Amount Payable",
                          "₹ ${cart.amountPayable.toStringAsFixed(0)}",
                          isBold: true,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  blurRadius: 5,
                  color: Colors.black12,
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  context.go('/payment');
                },
                child: const Text(
                  "Proceed to Payment",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSummaryRow(
    String title,
    String value, {
    bool isBold = false,
    Color? valueColor,
  }) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isBold ? 18 : 16,
            fontWeight:
                isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 18 : 16,
            fontWeight:
                isBold ? FontWeight.bold : FontWeight.normal,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}