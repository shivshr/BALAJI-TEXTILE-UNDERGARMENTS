import 'package:flutter/material.dart';
import 'product_list_screen.dart';

class CategoryScreen extends StatelessWidget {
  final String title;

  const CategoryScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    if (title == "KIDS") {
      return kidsFashionUI(context);
    }

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text(title)),
    );
  }

  // 🔥 MAIN KIDS UI
  Widget kidsFashionUI(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("KIDS"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

    SizedBox(height: 10),

    sectionTitle("Girl's Fashion"),
    SizedBox(height: 10),
    gridSection(context, girlsData(), "GIRLS"),

    SizedBox(height: 25),

    sectionTitle("Boy's Fashion"),
    SizedBox(height: 10),
    gridSection(context, boysData(), "BOYS"),

    SizedBox(height: 20),
  ],
)
      ),
    );
  }

  // 🔹 SECTION TITLE
  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        text,
        style: TextStyle(
  fontSize: 22,
  fontWeight: FontWeight.bold,
  letterSpacing: 0.5,
),
      ),
    );
  }

  // 🔥 GRID SECTION
  Widget gridSection(BuildContext context, List<Map<String, String>> data, String type) {
  return GridView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: data.length,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 4,
      crossAxisSpacing: 12,
      mainAxisSpacing: 16,
      childAspectRatio: 0.75,
    ),
    itemBuilder: (context, index) {
      final item = data[index];

      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductListScreen(
                category: title,
                ),
            ),
          );
        },
        child: Column(
          children: [

            // 🔥 IMAGE CARD (IMPROVED)
            Container(
              height: 85,
              width: 85,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Colors.grey[200],
                image: DecorationImage(
                  image: AssetImage(item["image"]!),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(height: 6),

            // 🔹 TEXT (IMPROVED)
            Text(
              item["title"]!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    },
  );
}

  // 👧 GIRLS DATA
  List<Map<String, String>> girlsData() {
    return [
      {"title": "Girl 0-3M", "image": "assets/kids/g1.webp"},
      {"title": "Girl 3-6M", "image": "assets/kids/g2.webp"},
      {"title": "Girl 6-12M", "image": "assets/kids/g3.webp"},
      {"title": "Girl 1-2Y", "image": "assets/kids/g4.webp"},
      {"title": "Girl 3-5Y", "image": "assets/kids/g5.jpeg"},
      {"title": "Girl 5-7Y", "image": "assets/kids/g6.jpeg"},
      {"title": "Girl 8-10Y", "image": "assets/kids/g7.png"},
      {"title": "Girl 11-13Y", "image": "assets/kids/g8.png"},
    ];
  }

  // 👦 BOYS DATA
  List<Map<String, String>> boysData() {
    return [
      {"title": "Boy 0-3M", "image": "assets/kids/b1.jpg"},
      {"title": "Boy 3-6M", "image": "assets/kids/b2.webp"},
      {"title": "Boy 6-12M", "image": "assets/kids/g3.jpeg"},
      {"title": "Boy 1-2Y", "image": "assets/kids/b4.webp"},
      {"title": "Boy 3-5YY", "image": "assets/kids/b5.jpeg"},
      {"title": "Boy 5-7Y", "image": "assets/kids/b6.webp"},
      {"title": "Boy 8-10Y", "image": "assets/kids/b7.webp"},
      {"title": "Boy 11-13Y", "image": "assets/kids/b8.webp"},
    ];
  }
}

// 🔥 PRODUCT SCREEN
