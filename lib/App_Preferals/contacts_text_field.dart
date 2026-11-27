import 'package:contacts_app/App_Assets/Colors/app_colors.dart';
import 'package:flutter/material.dart';

class ContactsTextField extends StatelessWidget {
  final String addUser;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType keyBoardType;
  

  const ContactsTextField({
    super.key,
    this.controller,
    this.validator,
    required this.addUser,
    required this.keyBoardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyBoardType,
      controller: controller,
      validator: validator,
      showCursor: true,
      cursorErrorColor: AppColors.lightRedColor,
      cursorColor: AppColors.goldColor,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: AppColors.goldColor,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.darkBlueColor,
        hintText: addUser,
        hintStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: AppColors.goldColor,
        ),
        contentPadding: EdgeInsets.all(16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(width: 2, color: AppColors.goldColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(width: 2, color: AppColors.goldColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(width: 2, color: AppColors.lightRedColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(width: 2, color: AppColors.lightRedColor),
        ),
      ),
    );
  }
}
