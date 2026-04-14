import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:marketplace/feature/auth/presentation/sing_up_screen.dart';

class RichTextButton extends StatelessWidget {
  final String textOne;
  final String textTwo;
  final String textButton;

  const RichTextButton({
    super.key, required this.textOne, required this.textTwo, required this.textButton,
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
            style: TextStyle(color: Colors.grey,fontWeight: .w400),
          ),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => SingUpScreen()));
              },
              child: Text(textButton, style: TextStyle(color: Colors.black,fontWeight: .w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
