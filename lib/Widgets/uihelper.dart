import 'package:flutter/material.dart';

class UiHelper {
  static CustomText({
    required String text,
    required double fontSize,
    required fontWeight,
    required color,
    required fontFamily,
  }) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        fontFamily: fontFamily,
      ),
    );
  }

  static CustomTextField({
    required TextEditingController controller,
    required String hintText,
    required bool toHide,
    required TextInputType textInputType,
    required fontWeight,
    required fontSize,
    required color,
    required fontFamily,
  }) {
    return Container(
      width: 343,
      height: 50,
      decoration: BoxDecoration(
        color: Color(0xFF121212),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.white24),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: TextField(
          controller: controller,
          obscureText: toHide,
          keyboardType: textInputType,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: fontWeight,
              color: color,
              fontFamily: fontFamily,
            ),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  static CustomImage({required String imagePath}) {
    return Image.asset("assets/images/$imagePath");
  }

  static CustomTextButton({
    required VoidCallback onPressed,
    required String text,
    required double fontSize,
    required fontWeight,
    required color,
    required fontFamily,
  }) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          fontFamily: fontFamily,
        ),
      ),
    );
  }

  static CustomButton({
    required VoidCallback onPressed,
    required String text,
    required double fontSize,
    required fontWeight,
    required color,
    required fontFamily,
  }) {
    return SizedBox(
      width: 343,
      height: 45,
      child: ElevatedButton(
        onPressed: () {
          onPressed();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF3797EF),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: color,
            fontFamily: fontFamily,
          ),
        ),
      ),
    );
  }
}
