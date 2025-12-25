import 'package:flutter/material.dart';

class LoginEmailInput extends StatelessWidget {
  const LoginEmailInput({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
          labelText: 'Email Address',
          labelStyle: TextStyle(
              fontSize: 12.5
          ),
          hintText: 'Enter your email',
          hintStyle: TextStyle(
              fontSize: 12.5
          ),
          prefixIcon: Icon(Icons.email),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              gapPadding: 3,
              borderSide: BorderSide(
                width: 1.8,
                color: Color.fromRGBO(0, 0, 0, 0.1),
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
      validator: (String? value){
        if(value == null || value.isEmpty){
          return 'Email cannot be empty';
        }
        return null;
      },
    );
  }
}