import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class LoginPasswordInput extends StatelessWidget {
  const LoginPasswordInput({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
          labelText: 'Password',
          labelStyle: TextStyle(
              fontSize: 12.5
          ),
          hintText: 'Enter your password',
          hintStyle: TextStyle(
              fontSize: 12.5
          ),
          suffixIcon: Icon(Iconsax.eye_slash4),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              gapPadding: 3,
              borderSide: BorderSide(
                width: 1.8,
                color: Colors.transparent,
              )
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                width: 1.8,
                color: Color.fromRGBO(0, 150, 136, 1),
              )
          )
      ),
      obscureText: true,
    );
  }
}
