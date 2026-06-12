import 'package:flutter/material.dart';
import '../models/mock_data.dart';
import '../widgets/product_card.dart';
import '../widgets/cart_badge.dart';

// Shows products filtered by a specific category
class CategoryProductsScreen extends StatelessWidget {
  final String category;

  const CategoryProductsScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    // Filter products by the selected category
    final categoryProducts =
        mockProducts.where((p) => p.category == category).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          category,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1D1D1F),
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF1D1D1F)),
        actions: const [
          CartBadge(), // Cart badge updates automatically via Consumer
          SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade200, height: 1),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categoryProducts.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          return ProductCard(product: categoryProducts[index]);
        },
      ),
    );
  }
}
