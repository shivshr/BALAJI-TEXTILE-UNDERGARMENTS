import 'package:flutter/material.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/banner_widget.dart';
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';
import '../data/category_data.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            BannerWidget(),

            Padding(
              padding: EdgeInsets.all(12),
              child: Text("SHOP BY CATEGORY",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),

            Row(
              children: categories.map((cat) {
                return Expanded(
                  child: CategoryCard(
                    title: cat["title"]!,
                    subtitle: cat["subtitle"]!,
                  ),
                );
              }).toList(),
            ),

            Padding(
              padding: EdgeInsets.all(12),
              child: Text("FEATURED PRODUCTS",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),

            SizedBox(
              height: 220,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  ProductCard("Kurti", "₹499"),
                  ProductCard("Kids T-shirt", "₹299"),
                  ProductCard("Men Shirt", "₹799"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}