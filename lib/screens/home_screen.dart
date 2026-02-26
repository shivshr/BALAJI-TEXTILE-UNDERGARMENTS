import '../screens/category_screen.dart';
import '../screens/product_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/product_card.dart';
import '../data/category_data.dart';
import '../data/product_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  void openCategory(BuildContext context, String category) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => CategoryScreen(title: category),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        onCategoryTap: (category) {
          print(category);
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
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "Favorite"),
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
        return Center(child: Text("Favorite ❤️"));
      case 2:
        return Center(child: Text("Cart"));
      case 3:
        return Center(child: Text("Profile"));
      default:
        return homeUI();
    }
  }

  // 🔥 HOME UI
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

  // 🔥 CATEGORY GRID (FINAL VERSION)
  Widget buildCategoryRow() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: categoryCards.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.5,
        ),
        itemBuilder: (context, index) {
          final cat = categoryCards[index];

          return GestureDetector(
            

onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => CategoryScreen(
        title: cat["title"]!,
      ),
    ),
  );
},
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: AssetImage(cat["image"]!),
                  fit: BoxFit.fitWidth,
                ),
              ),
              child: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.black.withOpacity(0.4),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cat["title"]!,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      cat["subtitle"]!,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // 🔥 BANNER
  Widget buildBannerSlider() {
    final banners = [
  {
    "image": "assets/images/banner1.png",
    "title": "New Summer Collection",
    "category": "SUMMER",
  },
  {
    "image": "assets/images/banner2.png",
    "title": "Ramzan & Ugadi Collection",
    "category": "ETHNIC",
  },
  {
    "image": "assets/images/banner3.png",
    "title": "Men Special Collection",
    "category": "MEN'S COLLECTION",
  },
  {
    "image": "assets/images/banner4.png",
    "title": "Women Special Collection",
    "category": "WOMEN'S COLLECTION",
  },
  {
    "image": "assets/images/banner5.png",
    "title": "Kids Collection",
    "category": "KIDS'S COLLECTION",
  },
];


    return Padding(
      padding: EdgeInsets.all(12),
      child: CarouselSlider(
        options: CarouselOptions(
          height: 180,
          autoPlay: true,
          enlargeCenterPage: true,
        ),
        items: banners.map((banner) {
  return GestureDetector(
    onTap: () {
      openCategory(context, banner["category"]!);
    },
    child: ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Stack(
        children: [

          // 🔥 IMAGE
          Image.asset(
            banner["image"]!,
            fit: BoxFit.cover,
            width: double.infinity,
          ),

          // 🔥 OVERLAY
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black54, Colors.transparent],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),

          // 🔥 TEXT
          Positioned(
            bottom: 20,
            left: 15,
            right: 15,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  banner["title"]!,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "10% OFF",
                  style: TextStyle(
                    color: Colors.amber,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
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

  // 🔥 TITLE
  Widget buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.star, color: Colors.amber),
          SizedBox(width: 6),
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(width: 6),
          Icon(Icons.star, color: Colors.amber),
        ],
      ),
    );
  }

  // 🔥 PRODUCTS
  Widget buildProductSlider() {
    return SizedBox(
      height: 180,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: products.map((p) {
          return Container(
            width: 140,
            margin: EdgeInsets.symmetric(horizontal: 8),
            child: ProductCard(
              name: p["name"]!,
              price: p["price"]!,
              image: p["image"]!,
              isFavorite: false,
              onFavoriteToggle: () {},
            ),
          );
        }).toList(),
      ),
    );
  }
}