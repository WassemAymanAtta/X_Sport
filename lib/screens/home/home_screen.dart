import 'package:flutter/material.dart';
import 'package:x_sport/core/constants/app_colors.dart';
import 'package:x_sport/data/products.dart';
import 'package:x_sport/screens/product_details/product_details_screen.dart';
import 'package:x_sport/widgets/categories.dart';
import 'package:x_sport/widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,

      appBar: AppBar(
        backgroundColor: AppColors.black,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu, color: AppColors.white),
        ),
        title: const Text(
          "X SPORT",
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: AppColors.white,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome Back 👋",
              style: TextStyle(
                color: AppColors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Find Your Best Outfit",
              style: TextStyle(color: AppColors.secondaryText, fontSize: 16),
            ),

            const SizedBox(height: 25),

            // Search Bar
            Container(
              height: 55,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: AppColors.darkSurface,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: AppColors.secondaryText),

                  SizedBox(width: 10),

                  Text(
                    "Search products...",
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            // Categories
            const Text(
              "Categories",
              style: TextStyle(
                color: AppColors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  CategoryChip(icon: Icons.sports_soccer, title: "Football"),
                  const SizedBox(width: 10),
                  CategoryChip(
                    icon: Icons.run_circle_outlined,
                    title: "Running",
                  ),
                  const SizedBox(width: 10),
                  CategoryChip(icon: Icons.fitness_center, title: "GYM"),
                  const SizedBox(width: 10),
                  CategoryChip(
                    icon: Icons.sports_basketball,
                    title: "Basketball",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            // Products
            const Text(
              "Popular Products",
              style: TextStyle(
                color: AppColors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 290,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];

                  return
                    Padding(
                        padding: const EdgeInsets.only(right: 15),
                 child: ProductCard(
                   onTap: () {
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                         builder: (context) => ProductDetailsScreen(
                           product: product,
                         ),
                       ),
                     );
                   },
                   title: product.title,
                   subtitle: product.subtitle,
                   price: product.price,
                   imageUrl: product.imageUrl,
                 )
                    );// هنا هنرجع ProductCard
                },
            ),
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
