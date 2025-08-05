import 'package:flutter/material.dart';
import 'package:prototype_kit/screen/confirm_code/confirm_code_screen.dart';
import 'package:prototype_kit/screen/login/password_field.dart';

class SignUpScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24),
              Text(
                "Sign up",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 8,
              ),
              Text("Create an account to get stated"),
              SizedBox(
                height: 24,
              ),
              Text(
                "Name",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 8,
              ),
              PasswordField(
                hintText: "Name",
                isPassword: false,
              ),
              SizedBox(
                height: 24,
              ),
              Text(
                "Email Address",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 8,
              ),
              PasswordField(
                hintText: "name@email.com",
                isPassword: false,
              ),
              SizedBox(
                height: 24,
              ),
              Text(
                "Password",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 8,
              ),
              PasswordField(
                hintText: "Create a password",
                isPassword: true,
              ),
              SizedBox(
                height: 16,
              ),
              PasswordField(
                hintText: "Confirm password",
                isPassword: true,
              ),
              SizedBox(
                height: 24,
              ),
              Row(
                children: [
                  Checkbox(value: false, onChanged: (bool? newValue) {}),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(color: Colors.black, fontSize: 12),
                        children: [
                          TextSpan(text: "I've read and agree with the "),
                          TextSpan(
                            text: "Terms and Conditions ",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(text: "and the "),
                          TextSpan(
                            text: "Privacy Policy",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Container(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ConfirmCodeScreen()));
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: Text(
                    "Sign up",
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
