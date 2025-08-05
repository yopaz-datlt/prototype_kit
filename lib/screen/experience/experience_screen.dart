import 'package:flutter/material.dart';
import 'package:prototype_kit/screen/experience/experience_item.dart';
import 'package:prototype_kit/screen/subscription/subscription_screen.dart';

class ExperienceScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            children: [
              LinearProgressIndicator(
                value: 0.5,
                color: Colors.blue,
              ),
              SizedBox(height: 41.0),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  textAlign: TextAlign.left,
                  "Personalise your experience",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Choose your interests"),
              ),
              SizedBox(
                height: 41,
              ),
              Expanded(
                child: ListView(
                  children: [
                    experienceItem("User Interface"),
                    experienceItem("User Experience"),
                    experienceItem("User Research"),
                    experienceItem("UX Writing"),
                    experienceItem("Service Design"),
                    experienceItem("Strategy"),
                    experienceItem("Strategy"),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SubscriptionScreen()));
                  },
                  child: Text(
                    "Next",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
