import 'package:custom_nav_bar/cart_page.dart';
import 'package:custom_nav_bar/home_page.dart';
import 'package:custom_nav_bar/profile_page.dart';
import 'package:custom_nav_bar/search_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomNavBar extends StatefulWidget {
  const CustomNavBar({super.key});

  @override
  CustomNavBarState createState() => CustomNavBarState();
}

class CustomNavBarState extends State<CustomNavBar> {
  var currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    List listOfIcons = [
      'icons/home.png',
      'icons/search.png',
      'icons/shopping-cart.png',
      'icons/user.png',
    ];

    List text = [
      'الرئيسية',
      'البحث',
      'السلة',
      'حسابي',
    ];

    List page = [
      HomePage(),
      SearchPage(),
      CartPage(),
      ProfilePage(),
    ];
    return Scaffold(
      body: page[currentIndex],
      bottomNavigationBar: Container(
        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        padding: EdgeInsets.symmetric(horizontal: 2),
        height: size.width * .17,
        decoration: BoxDecoration(
          color: Color(0xff40916c),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            listOfIcons.length,
            (index) => Expanded(
              child: InkWell(
                onTap: () {
                  setState(() {
                    currentIndex = index;
                  });
                },
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(height: 10),
                    Image.asset(
                      listOfIcons[index],
                      height: 21,
                      width: 21,
                      color: Colors.white,
                    ),
                    Text(
                      text[index],
                      style: GoogleFonts.cairo(
                        color: Colors.white,
                        fontSize: 8,
                      ),
                    ),
                    AnimatedContainer(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      height: 4,
                      width: index == currentIndex ? 36 : 0,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
