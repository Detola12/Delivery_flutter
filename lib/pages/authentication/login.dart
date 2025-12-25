import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iconsax/iconsax.dart';

import '../../theme/get_images.dart';
import '../../validators/login_email_input.dart';
import '../../validators/login_password_input.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: 80,
          title:
          SvgPicture.asset(
            GetImages.belle,
            height: 50.0,
            colorFilter: const ColorFilter.mode(
              Colors.black,
              BlendMode.srcIn,
            ),
          ),
          centerTitle: true,
          leading: IconButton(onPressed: (){
            Navigator.pop(context);
          },
              icon: Icon(Icons.arrow_back)),
        ),
        body: SafeArea(
          child: Padding(
              padding: const EdgeInsetsGeometry.symmetric(horizontal: 25, vertical: 30),
              child: Column(
                spacing: 20,
                children: [
                  Text('Log in to your account',
                    style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 34,
                        height: 1
                    ),
                  ),
                  Form(
                      key: _formKey,
                      child: Column(
                          spacing: 20,
                          children: [
                            LoginEmailInput(),
                            LoginPasswordInput(),
                          ]
                      )
                  ),
                  Spacer(),
                  SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text('Login',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600
                          ),
                        ),
                      )
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 6,
                    children: [
                      Text("Don't have an account?",
                        style: TextStyle(
                            color: Colors.black38
                        ),),
                      Text("Sign up",
                        style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationStyle: TextDecorationStyle.solid,
                            decorationColor: Colors.teal
                        ),
                      )
                    ],
                  )
                ],
              )
          ),
        )
    );
  }
}

