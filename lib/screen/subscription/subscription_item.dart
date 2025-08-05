import 'package:flutter/material.dart';
import 'package:prototype_kit/constants/colors.dart';

Widget subscriptionItem(
    String time, double discount, double money, String expeirationDate) {
  return Container(
    decoration: BoxDecoration(
      color: AppColors.aliceBlue,
      borderRadius: BorderRadius.circular(16),
    ),
    padding: EdgeInsets.all(16.0),
    margin: EdgeInsets.only(left: 24.0, right: 24.0, top: 8.0),
    child: Row(
      children: [
        Image.asset(
          'lib/assets/images/selected_radio_blue.png',
          width: 16.0,
          height: 16.0,
        ),
        SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              time,
              style: TextStyle(
                color: Colors.black,
                fontSize: 14.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            Visibility(
              visible: discount != 0,
              child: Text(
                "$discount% discount",
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 10,
                ),
              ),
            )
          ],
        ),
        Spacer(),
        Column(
          children: [
            Text(
              "€ $money",
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              expeirationDate,
              style: TextStyle(
                color: Colors.black,
                fontSize: 10,
              ),
            ),
          ],
        )
      ],
    ),
  );
}
