import 'package:flutter/material.dart';
import 'package:prototype_kit/screen/chat/chat_room_item.dart';

class ContactModel {
  final String name;
  final String message;

  ContactModel(this.name, this.message);
}

class ChatScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final chats = List.generate(
      30,
      (index) => ContactModel(
        "Haley James $index",
        "Stand up for what you believe in $index",
      ),
    );

    return SafeArea(
      child: Scaffold(
        body: Container(
          color: Colors.white,
          child: Column(
            children: [
              SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  SizedBox(width: 24),
                  Text(
                    "Edit",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Text("Chats",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      )),
                  Spacer(),
                  Image.asset(
                    'lib/assets/images/icon_edit.png',
                    width: 20,
                    height: 20,
                  ),
                  SizedBox(width: 24)
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: const Color.fromARGB(255, 228, 229, 236),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    icon: const Icon(Icons.search, color: Colors.black),
                    hintText: "Search",
                    border: InputBorder.none,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    final chat = chats[index];
                    return chatRoomItem(context, chat.name, chat.message);
                  },
                  itemCount: chats.length,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
