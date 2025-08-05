import 'package:flutter/material.dart';
import 'package:prototype_kit/screen/setting_screen/setting_item.dart';

class SettingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<String> settingItems = [
      "Saved Messages",
      "Recent Calls",
      "Devices",
      "Notifications",
      "Appearance",
      "Language",
      "Privacy & Security",
      "Storage"
    ];

    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            SizedBox(height: 20),
            Row(
              children: [
                Spacer(),
                Text(
                  "Settings",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer()
              ],
            ),
            SizedBox(height: 20),
            Image.asset(
              'lib/assets/images/icon_avatar_default.png',
              width: 80,
              height: 80,
            ),
            SizedBox(height: 16),
            Text(
              "Lucas Scott",
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "@lucasscott3",
              style: TextStyle(fontSize: 12),
            ),
            Expanded(
              child: ListView.builder(
                itemBuilder: (context, index) {
                  final item = settingItems[index];
                  return settingItem(item);
                },
                itemCount: 8,
              ),
            )
          ],
        ),
      ),
    );
  }
}
