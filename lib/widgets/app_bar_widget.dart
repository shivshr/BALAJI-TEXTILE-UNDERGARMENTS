import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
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
          SizedBox(width: 20),
          Text("MEN"),
          SizedBox(width: 10),
          Text("WOMEN"),
          SizedBox(width: 10),
          Text("KIDS"),
          Spacer(),
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 10),
          Text("Login", style: TextStyle(color: Colors.black)),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}