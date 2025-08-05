import 'package:flutter/material.dart';
import 'package:prototype_kit/constants/colors.dart';
import 'package:prototype_kit/screen/chat/chat_screen.dart';
import 'package:prototype_kit/screen/friend/friend_screen.dart';
import 'package:prototype_kit/screen/setting_screen/settings_screen.dart';

class BottomSheetTabScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _BottomSheetState();
}

class _BottomSheetState extends State<BottomSheetTabScreen> {
  int _currentIndex = 0;
  final List<Widget> _screens = [ChatScreen(), FriendScreen(), SettingScreen()];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
        bottomNavigationBar: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            selectedItemColor: Colors.blue,
            unselectedItemColor: AppColors.sonicSilver,
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.chat_bubble_outline),
                label: "Chats",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.people_outline),
                label: "Friends",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.chat_bubble_outline),
                label: "Settings",
              ),
            ]),
      ),
    );
  }
}
