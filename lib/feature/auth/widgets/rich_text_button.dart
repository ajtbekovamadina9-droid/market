import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:marketplace/feature/auth/presentation/sing_up_screen.dart';

class RichTextButton extends StatelessWidget {
  final String textOne;
  final String textTwo;
  final String textButton;
  final Function()? onPressed;

  const RichTextButton({
    super.key,
    required this.textOne,
    required this.textTwo,
    required this.textButton,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: textOne,
        style: TextStyle(color: Colors.red),
        children: [
          TextSpan(
            text: textTwo,
            style: TextStyle(color: Colors.grey, fontWeight: .w400),
          ),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: TextButton(
              onPressed: onPressed,
              child: Text(
                textButton,
                style: TextStyle(color: Colors.black, fontWeight: .w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
