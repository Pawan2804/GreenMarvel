import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F4),

      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text(
          'Green Marvels Admin',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () {
              context.go('/admin');
            },
            icon: const Icon(
              Icons.logout,
            ),
          ),

          const SizedBox(width: 8),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 1000,
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                //========================================
                // WELCOME
                //========================================

                const Text(
                  'Admin Dashboard',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Manage Green Marvels operations',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 28),

                //========================================
                // SUMMARY
                //========================================

                LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide =
                        constraints.maxWidth >= 700;

                    if (isWide) {
                      return const Row(
                        children: [
                          Expanded(
                            child: _SummaryCard(
                              title: 'Products',
                              value: '83',
                              icon: Icons.inventory_2_outlined,
                            ),
                          ),

                          SizedBox(width: 14),

                          Expanded(
                            child: _SummaryCard(
                              title: 'Orders',
                              value: '0',
                              icon: Icons.receipt_long_outlined,
                            ),
                          ),

                          SizedBox(width: 14),

                          Expanded(
                            child: _SummaryCard(
                              title: 'Customers',
                              value: '0',
                              icon: Icons.people_outline,
                            ),
                          ),
                        ],
                      );
                    }

                    return const Column(
                      children: [
                        _SummaryCard(
                          title: 'Products',
                          value: '83',
                          icon: Icons.inventory_2_outlined,
                        ),

                        SizedBox(height: 12),

                        _SummaryCard(
                          title: 'Orders',
                          value: '0',
                          icon: Icons.receipt_long_outlined,
                        ),

                        SizedBox(height: 12),

                        _SummaryCard(
                          title: 'Customers',
                          value: '0',
                          icon: Icons.people_outline,
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 32),

                //========================================
                // MANAGEMENT
                //========================================

                const Text(
                  'Management',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 18),

                LayoutBuilder(
                  builder: (context, constraints) {
                    final crossAxisCount =
                        constraints.maxWidth >= 800
                            ? 3
                            : constraints.maxWidth >= 500
                                ? 2
                                : 1;

                    return GridView.count(
                      crossAxisCount: crossAxisCount,
                      shrinkWrap: true,
                      physics:
                          const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.7,

                      children: [
                        _AdminMenuCard(
                          title: 'Products',
                          subtitle:
                              'Manage product master',
                          icon:
                              Icons.inventory_2_outlined,
                          onTap: () {
                            // Product Management
                            // will be connected next.
                          },
                        ),

                        _AdminMenuCard(
                          title: 'Orders',
                          subtitle:
                              'Manage customer orders',
                          icon:
                              Icons.receipt_long_outlined,
                          onTap: () {
                            // Order Management
                            // will be connected later.
                          },
                        ),

                        _AdminMenuCard(
                          title: 'Customers',
                          subtitle:
                              'View customer information',
                          icon:
                              Icons.people_outline,
                          onTap: () {
                            // Customer Management
                            // will be connected later.
                          },
                        ),

                        _AdminMenuCard(
                          title: 'Inventory',
                          subtitle:
                              'Manage stock availability',
                          icon:
                              Icons.warehouse_outlined,
                          onTap: () {
                            // Inventory Management
                            // will be connected later.
                          },
                        ),

                        _AdminMenuCard(
                          title: 'Featured Products',
                          subtitle:
                              'Control Home featured items',
                          icon:
                              Icons.star_outline,
                          onTap: () {
                            // Featured Products
                            // will later use the
                            // product master fields.
                          },
                        ),

                        _AdminMenuCard(
                          title: 'Reports',
                          subtitle:
                              'Sales and business reports',
                          icon:
                              Icons.bar_chart_outlined,
                          onTap: () {
                            // Reports will be
                            // connected later.
                          },
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 30),

                //========================================
                // FOUNDATION NOTICE
                //========================================

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius:
                        BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.green.shade100,
                    ),
                  ),
                  child: const Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: Colors.green,
                      ),

                      SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          'Admin Foundation v1.0 — '
                          'Product, order, customer, inventory '
                          'and reporting modules will be '
                          'connected progressively.',
                          style: TextStyle(
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//======================================================
// SUMMARY CARD
//======================================================

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius:
                    BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: Colors.green,
                size: 28,
              ),
            ),

            const SizedBox(width: 16),

            Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//======================================================
// ADMIN MENU CARD
//======================================================

class _AdminMenuCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _AdminMenuCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),

        child: Padding(
          padding: const EdgeInsets.all(18),

          child: Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius:
                      BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  size: 30,
                  color: Colors.green,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.chevron_right,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}