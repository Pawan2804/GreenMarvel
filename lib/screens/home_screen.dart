import 'package:flutter/material.dart';

import '../widgets/home_banner.dart';
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';
import '../widgets/pincode_card.dart';
import 'organic_products_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F4),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ================= HEADER =================

              Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.green,
                    child: Icon(
                      Icons.eco,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  const SizedBox(width: 14),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Green Marvels",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 2),

                        Text(
                          "Quality You Can Trust",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.notifications_none),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.person_outline),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ================= PIN CODE =================

              const PincodeCard(),

              const SizedBox(height: 22),

              // ================= SEARCH =================

              TextField(
                decoration: InputDecoration(
                  hintText: "Search products...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // ================= HERO BANNER =================

              const HomeBanner(),

              const SizedBox(height: 30),

              const Text(
                "Shop by Category",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  CategoryCard(
                    emoji: "🌿",
                    title: "DeHaat\nOrganic",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OrganicProductsScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(width: 12),

                  const CategoryCard(
                    emoji: "🌾",
                    title: "Millet\nMeals",
                  ),
                ],
              ),

              const SizedBox(height: 12),

              const Row(
                children: [
                  CategoryCard(
                    emoji: "🫒",
                    title: "Wooden Cold\nPressed Oils",
                  ),

                  SizedBox(width: 12),

                  CategoryCard(
                    emoji: "🥛",
                    title: "Amul\nDairy",
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                "Featured Products",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              const ProductCard(
                emoji: "🌿",
                productName: "DeHaat Organic Toor Dal",
                price: "₹210",
              ),

              const ProductCard(
                emoji: "🫒",
                productName: "Wooden Cold Pressed Groundnut Oil",
                price: "₹420",
              ),

              const ProductCard(
                emoji: "🥛",
                productName: "Amul Paneer",
                price: "₹95",
              ),

              const ProductCard(
                emoji: "🌾",
                productName: "Millet Upma Mix",
                price: "₹140",
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}