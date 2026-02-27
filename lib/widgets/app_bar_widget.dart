import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Function(String) onCategoryTap;

  const CustomAppBar({
  Key? key,
  required this.onCategoryTap,
}) : super(key: key);
  @override
  Size get preferredSize => Size.fromHeight(140);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFB2DFDB), Color(0xFFE0F7FA)],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              // 🔥 LOCATION ROW
              Row(
                children: [
                  Icon(Icons.location_on, size: 18),
                  SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      "167, 1401, 4th Tank Road",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  CircleAvatar(
                    radius: 16,
                    child: Icon(Icons.person, size: 18),
                  )
                ],
              ),

              // 🔥 SEARCH ROW (FIX OVERFLOW)
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      height: 40,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.search, size: 18),
                          SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              "Search Products",
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 8),

                  // 🔥 FIXED BUTTON (NO OVERFLOW)
                  Flexible(
                    child: Container(
                      height: 50,
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                         "Try" 
                        "At Home",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),

           // 🔥 CATEGORY BUTTONS (IMPORTANT)
             
            ],
          ),
        ),
      ),
    );
  }

  Widget categoryBtn(String title) {
    return GestureDetector(
      onTap: () => onCategoryTap(title),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }
}