import 'package:flutter/material.dart';
import 'package:prototype_kit/screen/chat/details/chat_details_screen.dart';

Widget chatRoomItem(BuildContext context, String name, String mesage) {
  return GestureDetector(
    onTap: () => {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => ChatDetailsScreen()))
    },
    child: Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Image.asset(
            'lib/assets/images/icon_avatar_default.png',
            width: 40,
            height: 40,
          ),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(mesage)
            ],
          )
        ],
      ),
    ),
  );
}
