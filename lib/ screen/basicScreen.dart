import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:responsive/responsiveScreen/desktop.dart';
import 'package:responsive/responsiveScreen/mobile.dart';
import 'package:responsive/responsiveScreen/tablet.dart';

import '../core/appColor.dart';

class ResponsiveHome extends StatefulWidget {
  const ResponsiveHome({super.key});

  @override
  State<ResponsiveHome> createState() => _ResponsiveHomeState();
}

class _ResponsiveHomeState extends State<ResponsiveHome> {

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        backgroundColor: AppColor.bgScaffold,

        body: LayoutBuilder(
          builder: (context, constraints) {

            // Mobile
            if (constraints.maxWidth < 600) {
              return MobileLayout();
            }

            // Tablet
            else if (constraints.maxWidth < 900) {
              return TabletLayout();
            }

            // Desktop
            else {
              return DesktopLayout();
            }
          },
        ),

        bottomNavigationBar: BottomNavigationBar(

        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColor.bg,
        selectedItemColor: AppColor.selectedItem,
        unselectedItemColor: AppColor.unselectedItem,
        items: [
          BottomNavigationBarItem(
            icon: Lottie.asset(
              "assets/animations/all_button.json",
              height: 30,
            ),
            label: "All",
          ),

          BottomNavigationBarItem(
            icon: Lottie.asset(
              "assets/animations/black_button.json",
              height: 30,
            ),
            label: "Black",

          ),

          BottomNavigationBarItem(
            icon: Lottie.asset(
              "assets/animations/white_button.json",
              height: 30,
            ),
            label: "White",
          ),

          BottomNavigationBarItem(
            icon: Lottie.asset(
              "assets/animations/basic_button.json",
              height: 30,
            ),
            label: "Basic",
          ),
        ],
      ),
      ),
    );
  }
}