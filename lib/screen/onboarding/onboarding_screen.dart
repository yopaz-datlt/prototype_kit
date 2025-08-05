import 'package:flutter/material.dart';
import 'package:prototype_kit/constants/colors.dart';
import 'package:prototype_kit/screen/experience/experience_screen.dart';

class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            Image.asset('lib/assets/images/background.png'),
            Container(
              padding: EdgeInsets.all(24.0),
              child: Row(
                children: [
                  Image.asset(
                    'lib/assets/images/dot_blue.png',
                    width: 8.0,
                    height: 8.0,
                  ),
                  Padding(padding: EdgeInsets.only(left: 8.0)),
                  Image.asset(
                    'lib/assets/images/dot_gray.png',
                    width: 8.0,
                    height: 8.0,
                  ),
                  Padding(padding: EdgeInsets.only(left: 8.0)),
                  Image.asset(
                    'lib/assets/images/dot_gray.png',
                    width: 8.0,
                    height: 8.0,
                  )
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 24.0),
              child: Text(
                "Create a prototype in just a few minutes",
                style: TextStyle(
                  fontSize: 24.0,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 24.0, top: 12.0),
              child: Text(
                "Enjoy these pre-made components and worry only about creating the best product ever.",
                style: TextStyle(fontSize: 12.0, color: AppColors.sonicSilver),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              width: double.infinity,
              margin: EdgeInsets.only(top: 32.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.brandeisBlue),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ExperienceScreen()),
                  );
                },
                child: Text(
                  "Next",
                  style: TextStyle(fontSize: 12.0, color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
