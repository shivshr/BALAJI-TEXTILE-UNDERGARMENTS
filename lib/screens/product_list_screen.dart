import 'package:flutter/material.dart';
import '../data/product_data.dart';
import '../widgets/product_card.dart';

class ProductListScreen extends StatefulWidget {
  final String category;
  final String? type; 

const ProductListScreen({
  super.key,
  required this.category,
  this.type,   // ✅ ADD THIS LINE
});
  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<String> favoriteItems = [];

  @override
  Widget build(BuildContext context) {
    // 🔥 Filter products by category
    final filtered = products.where((p) {
  if (widget.type == null) {
    return p["category"] == widget.category;
  }
  return p["category"] == widget.category &&
         p["type"] == widget.type;
}).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
      ),

      body: filtered.isEmpty
          ? Center(
              child: Text(
                "No products found",
                style: TextStyle(fontSize: 16),
              ),
            )
          : GridView.builder(
              padding: EdgeInsets.all(12),
              itemCount: filtered.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (_, i) {
                final p = filtered[i];
                final name = p["name"]!;

                return ProductCard(
                  name: name,
                  price: p["price"]!,
                  image: p["image"]!,
                  isFavorite: favoriteItems.contains(name),
                  onFavoriteToggle: () {
                    setState(() {
                      if (favoriteItems.contains(name)) {
                        favoriteItems.remove(name);
                      } else {
                        favoriteItems.add(name);
                      }
                    });
                  },
                );
              },
            ),
    );
  }
}