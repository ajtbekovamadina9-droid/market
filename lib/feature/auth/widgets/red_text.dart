
import 'package:flutter/material.dart';

class RedText extends StatelessWidget {
  final String title;
  final Function()? onPressed;
  const RedText({super.key, required this.title, this.onPressed, });

  @override
  Widget build(BuildContext content) {
    return TextButton(onPressed: onPressed, child: Text(title,style: TextStyle(
      fontSize: 15,
      fontWeight: .w500,
      color: Colors.red
    ),));
  }
}

