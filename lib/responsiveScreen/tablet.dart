import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../core/appColor.dart';
import '../widget/search_bar.dart';

class TabletLayout extends StatelessWidget {
  const TabletLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          CustomSearchBar(height: 42, fontSize: 13, iconSize: 16),

           SizedBox(height: 40),

          Row(
            children:
            [
              Text("Categories",
                style: TextStyle(
                  color: AppColor.categories,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Lottie.asset(
                "assets/animations/list.json",
                height: 30,
              ),

            ],
          ),

          const SizedBox(height: 20),

          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,

              children: [

                colorBox(AppColor.red, "Red"),
                colorBox(AppColor.blue, "Blue"),
                colorBox(AppColor.green, "Green"),
                colorBox(AppColor.black, "Black"),
                colorBox(AppColor.white, "White"),
                colorBox(AppColor.purple, "Purple"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget colorBox(Color color, String text) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: color == AppColor.categories
                ? AppColor.boxWhite
                : AppColor.categories,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}