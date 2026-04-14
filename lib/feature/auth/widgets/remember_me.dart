import 'package:flutter/material.dart';

class RememberMe extends StatefulWidget {
  const RememberMe({super.key});

  @override
  State<RememberMe> createState() => _RememberMeState();
}

class _RememberMeState extends State<RememberMe> {
  bool isRememberMe = true;
  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text('Remember me',style: TextStyle(fontSize: 15,fontWeight: .w600,color: Colors.black),),
        Transform.scale(
          scale: 0.8,
          child: Switch(
            activeColor: Colors.green,
            hoverColor: Colors.green,
            splashRadius: 10,
            value: isRememberMe, onChanged: (value) {
            setState(() {
              isRememberMe=value;
            });
          },
          ),
        ),
      ],
    );
  }
}