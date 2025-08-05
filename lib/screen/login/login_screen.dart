import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:prototype_kit/constants/colors.dart';
import 'package:prototype_kit/screen/chat/bottom_sheet_tab_screen.dart';
import 'package:prototype_kit/screen/login/password_field.dart';
import 'package:prototype_kit/screen/sign_up/sign_up_screen.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Image.asset(
                'lib/assets/images/background.png',
                fit: BoxFit.cover,
              ),
            ),
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 40),
                  Text(
                    "Welcome!",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 24),
                  PasswordField(hintText: "Email Address", isPassword: false),
                  SizedBox(height: 24),
                  PasswordField(hintText: "Password", isPassword: true),
                  SizedBox(height: 20),
                  Text(
                    "Forgot password?",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => BottomSheetTabScreen()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                      ),
                      child: Text(
                        'Login',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Spacer(),
                      Text("Not a member?"),
                      SizedBox(width: 4),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SignUpScreen()));
                        },
                        child: Text(
                          "Register now",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      Spacer()
                    ],
                  ),
                  SizedBox(height: 24),
                  Container(
                    color: AppColors.sonicSilver,
                    height: 1,
                  ),
                  SizedBox(height: 24),
                  Align(
                    alignment: Alignment.center,
                    child: Text("Or continue with"),
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Spacer(),
                      Image.asset(
                        'lib/assets/images/icon_google.png',
                        height: 40,
                        width: 40,
                      ),
                      SizedBox(width: 12),
                      Image.asset(
                        'lib/assets/images/icon_apple.png',
                        height: 40,
                        width: 40,
                      ),
                      SizedBox(width: 12),
                      Image.asset(
                        'lib/assets/images/icon_facebook.png',
                        height: 40,
                        width: 40,
                      ),
                      Spacer()
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
