import 'dart:async';
import 'package:flutter/material.dart';

class BannerWidget extends StatefulWidget {
  @override
  _BannerWidgetState createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<BannerWidget> {
  final PageController _controller = PageController();
  int currentPage = 0;

  final List<Map<String, String>> banners = [
    {
      "title": "New Summer Collection",
      "offer": "Flat 10% OFF",
      "image": "https://images.unsplash.com/photo-1521335629791-ce4aec67dd53"
    },
    {
      "title": "Ramzan & Ugadi Collection",
      "offer": "Special Offers",
      "image": "https://images.unsplash.com/photo-1618354691373-d851c5c3a990"
    },
    {
      "title": "Mens Special Collection",
      "offer": "Flat 10% OFF",
      "image": "https://images.unsplash.com/photo-1520975922323-9b4d1c0c66c5"
    },
    {
      "title": "Women Special Collection",
      "offer": "Flat 10% OFF",
      "image": "https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e"
    },
    {
      "title": "Kids Collection",
      "offer": "Flat 10% OFF",
      "image": "https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9"
    },
  ];

  @override
  void initState() {
    super.initState();

    // 🔥 AUTO SLIDER
    Timer.periodic(Duration(seconds: 3), (timer) {
      if (currentPage < banners.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }

      _controller.animateToPage(
        currentPage,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        // 🔥 SLIDER
        SizedBox(
          height: 220,
          child: PageView.builder(
            controller: _controller,
            itemCount: banners.length,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              final banner = banners[index];

              return Container(
                margin: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: NetworkImage(banner["image"]!),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.black.withOpacity(0.35),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      // 🔥 TITLE (BIGGER NOW)
                      Text(
                        banner["title"]!,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20, // 🔥 increased
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(height: 8),

                      // 🔥 ANIMATED OFFER TEXT
                      TweenAnimationBuilder(
                        tween: Tween<double>(begin: 0.8, end: 1),
                        duration: Duration(milliseconds: 800),
                        builder: (context, double value, child) {
                          return Transform.scale(
                            scale: value,
                            child: child,
                          );
                        },
                        child: Text(
                          banner["offer"]!,
                          style: TextStyle(
                            color: Colors.amber, // 🔥 GOLDEN
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        // 🔥 DOT INDICATOR
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            banners.length,
            (index) => Container(
              margin: EdgeInsets.symmetric(horizontal: 4),
              width: currentPage == index ? 16 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: currentPage == index
                    ? Colors.red
                    : Colors.grey,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }
}