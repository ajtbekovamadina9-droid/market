
import 'package:flutter/material.dart';

class CircleButton extends StatelessWidget {
  final String image;
  final Function()? onTap;
  const CircleButton({super.key, this.image = 'assets/images/onboarding.png', this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        backgroundColor: Color(0xFFF5F6FA),
        child: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
      ),
    );
  }
}
