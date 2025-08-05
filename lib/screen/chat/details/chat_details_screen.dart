import 'package:flutter/material.dart';
import 'package:prototype_kit/screen/chat/details/chat_details_item.dart';
import 'package:prototype_kit/screen/chat/details/message_model.dart';

class ChatDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List messageModels = [
      MessageModel("Hey Lucas!", "Brooke", false),
      MessageModel("How's your project going?", null, false),
      MessageModel("Hi Brooke!", "Lucas", true)
    ];
    return SafeArea(
      child: Scaffold(
        body: Container(
          margin: EdgeInsets.only(left: 24, right: 16, top: 16),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Image.asset(
                      "lib/assets/images/icon_back.png",
                      width: 20,
                      height: 20,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "Brooke Davis",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Spacer(),
                  Image.asset(
                    'lib/assets/images/icon_avatar_default.png',
                    width: 40,
                    height: 40,
                  )
                ],
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: messageModels.length,
                  itemBuilder: (context, index) {
                    final item = messageModels[index];
                    return chatDetailsItem(item);
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
