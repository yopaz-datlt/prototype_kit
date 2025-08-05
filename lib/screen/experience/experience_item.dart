import 'package:flutter/material.dart';
import 'package:prototype_kit/constants/colors.dart';

Widget experienceItem(String title) {
  return Container(
    margin: EdgeInsets.only(top: 8.0),
    width: double.infinity,
    padding: EdgeInsets.all(16.0),
    decoration: BoxDecoration(
        color: AppColors.aliceBlue, borderRadius: BorderRadius.circular(16)),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(color: Colors.black),
        ),
        Align(
          alignment: Alignment.topRight,
          child: Image.asset(
            'lib/assets/images/right_button.png',
            width: 12,
            height: 12,
          ),
        )
      ],
    ),
  );
}
