import 'package:flutter/material.dart';
import '../screens/category_screen.dart';

class CustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final Function(String) onCategoryTap;
  final String? selectedCategory;

  CustomAppBar({
    required this.onCategoryTap,
    required this.selectedCategory,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      title: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Balaji",
                  style: TextStyle(color: Colors.black)),
              Text("Textile & Garments",
                  style: TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),

          SizedBox(width: 25),

          menuItem(context, "MEN"),
          SizedBox(width: 12),
          menuItem(context, "WOMEN"),
          SizedBox(width: 12),
          menuItem(context, "KIDS"),

          Spacer(),

          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 10),

          Text("Login", style: TextStyle(color: Colors.black)),
        ],
      ),
    );
  }

  Widget menuItem(BuildContext context, String title) {
  bool isSelected = selectedCategory == title;

  return InkWell(
    onTap: () {
      onCategoryTap(title);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CategoryScreen(title: title),
        ),
      );
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: isSelected ? Colors.red : Colors.black,
        ),
      ),
    ),
  );
}

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}