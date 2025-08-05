import 'package:flutter/material.dart';
import 'package:prototype_kit/constants/colors.dart';

Widget settingItem(String title) {
  return Column(
    children: [
      Container(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.black,
                fontSize: 14,
              ),
            ),
            Spacer(),
            Image.asset(
              'lib/assets/images/icon_right_button.png',
              width: 12,
              height: 12,
            )
          ],
        ),
      ),
      Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        color: AppColors.sonicSilver,
        height: 1,
      )
    ],
  );
}
