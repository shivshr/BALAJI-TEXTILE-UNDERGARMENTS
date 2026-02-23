import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String price;

  ProductCard(this.name, this.price);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: EdgeInsets.only(left: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 5)
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius:
                BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              "https://picsum.photos/200?$name",
              height: 130,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 5),
          Text(name,
              style: TextStyle(fontWeight: FontWeight.bold)),
          Text(price,
              style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}