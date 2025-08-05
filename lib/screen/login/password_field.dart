import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  final String hintText;
  final bool isPassword;

  const PasswordField(
      {super.key, required this.hintText, required this.isPassword});

  @override
  State<StatefulWidget> createState() => _PasswordFiledState();
}

class _PasswordFiledState extends State<PasswordField> {
  bool _isShowIcon = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: _isShowIcon,
      decoration: InputDecoration(
        hintText: widget.hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue),
          borderRadius: BorderRadius.circular(12),
        ),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _isShowIcon = !_isShowIcon;
                  });
                },
                icon: Icon(
                  _isShowIcon ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
              )
            : null,
      ),
    );
  }
}
