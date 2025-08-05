import 'package:flutter/material.dart';
import 'package:prototype_kit/constants/colors.dart';
import 'package:prototype_kit/screen/login/login_screen.dart';
import 'package:prototype_kit/screen/subscription/subscription_item.dart';

class SubscriptionScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            SizedBox(height: 48.0),
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(left: 32.0),
              child: Text(
                "Choose your subscription plan",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 24.0,
                ),
              ),
            ),
            SizedBox(
              height: 16.0,
            ),
            Container(
              margin: EdgeInsets.only(left: 32.0),
              width: double.infinity,
              child: Text(
                "And get a 7-day free trial",
                style: TextStyle(
                  color: AppColors.sonicSilver,
                  fontSize: 14.0,
                ),
              ),
            ),
            SizedBox(height: 46.0),
            subscriptionItem("Yearly", -66.0, 94.80, "every year"),
            subscriptionItem("Monthly", -53.0, 10.09, "every month"),
            subscriptionItem("Weekly", 0, 5.90, "every day"),
            Container(
              margin: EdgeInsets.only(top: 32, left: 24, right: 24),
              padding: EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.ghostWhite,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "You'll get",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Image.asset(
                        'lib/assets/images/icon_star_filled.png',
                        width: 10,
                        height: 10,
                      ),
                      SizedBox(
                        width: 12,
                      ),
                      Text(
                        "Unlimited access",
                        style: TextStyle(fontSize: 12),
                      )
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Image.asset(
                        'lib/assets/images/icon_star_filled.png',
                        width: 10,
                        height: 10,
                      ),
                      SizedBox(
                        width: 12,
                      ),
                      Text(
                        "200GB storage",
                        style: TextStyle(fontSize: 12),
                      )
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Image.asset(
                        'lib/assets/images/icon_star_filled.png',
                        width: 10,
                        height: 10,
                      ),
                      SizedBox(
                        width: 12,
                      ),
                      Text(
                        "Sync all your devices",
                        style: TextStyle(fontSize: 12),
                      )
                    ],
                  ),
                ],
              ),
            ),
            Spacer(),
            Container(
              margin: EdgeInsets.all(24),
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: Text(
                  "Subscribe",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
