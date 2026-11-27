import 'package:flutter/material.dart';

class ContactsButton extends StatelessWidget {
  final String buttonText;
  final void Function() onPressed;
  final Color bgColor;
  final Color fgColor;

  const ContactsButton({
    super.key,
    required this.buttonText,
    required this.onPressed,
    required this.bgColor,
    required this.fgColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: fgColor,
        overlayColor: Colors.transparent,
        padding: EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
      ),
      child: Text(
        buttonText,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }
}
