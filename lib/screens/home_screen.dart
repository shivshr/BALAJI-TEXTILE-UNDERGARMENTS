import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';
import '../data/category_data.dart';
import '../data/product_data.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        selectedCategory: selectedCategory,
        onCategoryTap: (cat) {
          setState(() {
            selectedCategory = cat;
          });
        },
      ),

      body: getScreen(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "Category"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  // 🔥 SCREEN SWITCH
  Widget getScreen() {
    switch (selectedIndex) {
      case 0:
        return homeUI();
      case 1:
        return Center(child: Text("Category Screen"));
      case 2:
        return Center(child: Text("Cart Screen"));
      case 3:
        return Center(child: Text("Profile Screen"));
      default:
        return homeUI();
    }
  }

  // 🔥 MAIN HOME UI
  Widget homeUI() {
    return SingleChildScrollView(
      child: Column(
        children: [
          buildBannerSlider(),
          buildSectionTitle("SHOP BY CATEGORY"),
          buildCategoryRow(),
          buildSectionTitle("FEATURED PRODUCTS"),
          buildProductSlider(),
        ],
      ),
    );
  }

  // 🔥 BANNER SLIDER
  Widget buildBannerSlider() {
    final banners = [
      "New Summer Collection",
      "Ramzan & Ugadi Collection",
      "Men Special Collection",
      "Women Special Collection",
      "Kids Collection"
    ];

    return Padding(
      padding: EdgeInsets.all(12),
      child: CarouselSlider(
        options: CarouselOptions(
          height: 180,
          autoPlay: true,
          enlargeCenterPage: true,
        ),
        items: banners.map((text) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.black87,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    text,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 5),
                  TweenAnimationBuilder(
                    tween: Tween<double>(begin: 0.8, end: 1.2),
                    duration: Duration(seconds: 1),
                    builder: (context, double scale, child) {
                      return Transform.scale(
                        scale: scale,
                        child: child,
                      );
                    },
                    child: Text(
                      "10% OFF",
                      style: TextStyle(
                        color: Colors.amber,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // 🔥 SECTION TITLE
  Widget buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.star, color: Colors.amber, size: 18),
          SizedBox(width: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          SizedBox(width: 6),
          Icon(Icons.star, color: Colors.amber, size: 18),
        ],
      ),
    );
  }

  // 🔥 CATEGORY ROW
  Widget buildCategoryRow() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: categories.map((cat) {
          return Expanded(
            child: CategoryCard(
              title: cat["title"]!,
              subtitle: cat["subtitle"]!,
              image: cat["image"]!,
            ),
          );
        }).toList(),
      ),
    );
  }

  // 🔥 PRODUCT SLIDER
  Widget buildProductSlider() {
    return SizedBox(
      height: 220,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: products.map((p) {
          return ProductCard(p["name"]!, p["price"]!);
        }).toList(),
      ),
    );
  }
}