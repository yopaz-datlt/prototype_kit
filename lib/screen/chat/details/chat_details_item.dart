import 'package:flutter/material.dart';
import 'package:prototype_kit/constants/colors.dart';
import 'package:prototype_kit/screen/chat/details/message_model.dart';

Widget chatDetailsItem(MessageModel messageModel) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        margin: EdgeInsets.only(top: 10),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 171, 213, 247),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: messageModel.isYourMessage == true
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.end,
          children: [
            Visibility(
              visible: messageModel.userName != null,
              child: Text(
                messageModel.userName.toString(),
                style: TextStyle(
                  color: AppColors.sonicSilver,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              messageModel.message,
              style: TextStyle(
                color: Colors.black,
                fontSize: 14,
              ),
            )
          ],
        ),
      ),
    ],
  );
}
