import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../providers/customer_provider.dart';
import '../../providers/session_provider.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  Widget buildTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color iconColor = AppColors.primaryGreen,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: iconColor,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
        ),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final customer =
        Provider.of<CustomerProvider>(context).customer;

    final session =
        Provider.of<SessionProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("My Account"),
        centerTitle: true,
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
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

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          //---------------------------------
          // Customer Card
          //---------------------------------

          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [

                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: AppColors.lightGreen,
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: AppColors.primaryGreen,
                    ),
                  ),

                  const SizedBox(width: 18),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Text(
                          customer?.fullName ??
                              "Guest User",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          session.mobileNumber.isEmpty
                              ? "Not Available"
                              : "+91 ${session.mobileNumber}",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 28),

          //---------------------------------
          // My Orders
          //---------------------------------

          buildTile(
            icon: Icons.shopping_bag_outlined,
            title: "My Orders",
            onTap: () {
              context.go('/my-orders');
            },
          ),

          //---------------------------------
          // Addresses
          //---------------------------------

          buildTile(
            icon: Icons.location_on_outlined,
            title: "My Addresses",
            onTap: () {
              context.go('/address?from=home');
            },
          ),

          //---------------------------------
          // Wishlist
          //---------------------------------

          buildTile(
            icon: Icons.favorite_border,
            title: "Wishlist",
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Coming Soon"),
                ),
              );
            },
          ),

          //---------------------------------
          // Payments
          //---------------------------------

          buildTile(
            icon: Icons.payment_outlined,
            title: "Payments",
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Coming Soon"),
                ),
              );
            },
          ),

          //---------------------------------
          // Rewards
          //---------------------------------

          buildTile(
            icon: Icons.card_giftcard_outlined,
            title: "Rewards",
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Coming Soon"),
                ),
              );
            },
          ),

          //---------------------------------
          // Settings
          //---------------------------------

          buildTile(
            icon: Icons.settings_outlined,
            title: "Settings",
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Coming Soon"),
                ),
              );
            },
          ),

          //---------------------------------
          // Help
          //---------------------------------

          buildTile(
            icon: Icons.support_agent_outlined,
            title: "Help & Support",
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Coming Soon"),
                ),
              );
            },
          ),

          const SizedBox(height: 30),

          //---------------------------------
          // Logout
          //---------------------------------

          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.logout),
              label: const Text(
                "Logout",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(14),
                ),
              ),
              onPressed: () {
                session.logout();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "You have been logged out successfully.",
                    ),
                  ),
                );

                context.go('/');
              },
            ),
          ),

          const SizedBox(height: 30),

          //---------------------------------
          // Footer
          //---------------------------------

          const Center(
            child: Text(
              "Green Marvels\nQuality You Can Trust",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}