import 'package:flutter/material.dart';
import 'package:instagram_clone/Screens/Login/loginscreen.dart';
import 'package:instagram_clone/Widgets/uihelper.dart';

class SingUpScreen extends StatelessWidget{
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.CustomImage(imagePath: "Instagram.png"),
            SizedBox(height: 50),
            Form(
              child: Column(
                children: [
                  UiHelper.CustomTextField(
                    controller: usernameController,
                    hintText: "Username",
                    toHide: false,
                    textInputType: TextInputType.text,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontFamily: "regular",
                  ),
                  SizedBox(height: 15),
                  UiHelper.CustomTextField(
                    controller: emailController,
                    hintText: "Email",
                    toHide: false,
                    textInputType: TextInputType.emailAddress,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontFamily: "regular",
                  ),
                  SizedBox(height: 15),
                  UiHelper.CustomTextField(
                    controller: passwordController,
                    hintText: "Password",
                    toHide: false,
                    textInputType: TextInputType.visiblePassword,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontFamily: "regular",
                  ),

                  SizedBox(height: 30),
                  UiHelper.CustomButton(
                    onPressed: () {},
                    text: "Sign Up",
                    fontSize: 14.0,
                    fontWeight: FontWeight.w700,
                    color: Colors.white60,
                    fontFamily: "regular",
                  ),
                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      UiHelper.CustomText(
                        text: "Already have an account?",
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: Colors.white60,
                        fontFamily: "regular",
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        },
                        child: Text(
                          "Sign in.",
                          style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF3797EF),
                            fontFamily: "regular",
                          ),
                        ),
                      ),
                    ],
                  ),
                ]
              )
            )
          ]
        )
      )
    );
  }

}