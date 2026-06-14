import 'package:flutter/material.dart';

import '../core/appColor.dart';

class CustomSearchBar extends StatelessWidget {
  final double
      height ,
      fontSize ,
      iconSize;


   const CustomSearchBar({
    super.key,
    this.height = 45,
    this.fontSize = 14,
    this.iconSize = 18,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        style: TextStyle(color: AppColor.Text, fontSize: fontSize),
        decoration: InputDecoration(
          hintText: "Search...",
          hintStyle: TextStyle(color: AppColor.hintText, fontSize: fontSize),
          filled: true,
          fillColor: Color(0xFF1E1E1E),
          prefixIcon: Icon(Icons.search, color: AppColor.Icon, size: iconSize),
          suffixIcon: Padding(
            padding: EdgeInsets.all(6),
            child: CircleAvatar(
              radius: iconSize,
              backgroundColor: AppColor.bgAvatar,
              child: Icon(Icons.person, color: AppColor.profileIcon, size: iconSize),
            ),
          ),
          contentPadding: EdgeInsets.symmetric(vertical: height / 3),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(height / 2),
            borderSide: BorderSide.none,
          ),
        ),
    );
  }
}