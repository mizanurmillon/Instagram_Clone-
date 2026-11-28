import 'package:flutter/material.dart';
import 'package:instagram_clone/Screens/Login/singupscreen.dart';
import 'package:instagram_clone/Screens/bottomnav/bottomnavscreen.dart';
import 'package:instagram_clone/Widgets/uihelper.dart';

class LoginScreen extends StatelessWidget {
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 40.0),
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            "Forgot password?",
                            style: TextStyle(
                              fontSize: 13.0,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF3797EF),
                              fontFamily: "regular",
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  UiHelper.CustomButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BottomNavScreen(),
                        ),
                      );
                    },
                    text: "Log In",
                    fontSize: 14.0,
                    fontWeight: FontWeight.w700,
                    color: Colors.white60,
                    fontFamily: "regular",
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      UiHelper.CustomImage(imagePath: "Icon.png"),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Log in with Facebook",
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
                  SizedBox(height: 25),
                  UiHelper.CustomText(
                    text: "Or",
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                    color: Colors.white60,
                    fontFamily: "regular",
                  ),
                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      UiHelper.CustomText(
                        text: "Don’t have an account?",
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
                              builder: (context) => SingUpScreen(),
                            ),
                          );
                        },
                        child: Text(
                          "Sign up.",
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
