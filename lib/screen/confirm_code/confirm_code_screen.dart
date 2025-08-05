import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:prototype_kit/constants/colors.dart';
import 'package:prototype_kit/screen/login/login_screen.dart';

class ConfirmCodeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 88,
          ),
          Text(
            "Enter confirmation code",
            style: TextStyle(
                color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 8,
          ),
          Text(
            "A 4-digit code was sent to \naccount@gmail.com",
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: 40,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 80),
            child: PinCodeTextField(
              appContext: context,
              length: 4,
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(10),
                fieldHeight: 48,
                fieldWidth: 48,
                selectedColor: Colors.blue,
                activeColor: AppColors.sonicSilver,
                inactiveColor: AppColors.sonicSilver,
              ),
              keyboardType: TextInputType.number,
            ),
          ),
          SizedBox(
            height: 40,
          ),
          Text(
            "Resend code",
            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 28,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 24),
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => LoginScreen()));
              },
              child: Text(
                "Continue",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            ),
          )
        ],
      ),
    ));
  }
}
