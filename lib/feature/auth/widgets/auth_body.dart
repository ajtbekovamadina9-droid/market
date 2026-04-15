import 'package:flutter/material.dart';

class AuthBody extends StatelessWidget {
  final String title;
  final String textButton;
  final Widget body;
  final String? bottomText;
  final String? bottomTextButton;


  const AuthBody({
    super.key,
    required this.title,
    required this.textButton,
    required this.body,
    this.bottomText, this.bottomTextButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFEFEFE),
      appBar: AppBar(
        backgroundColor: Color(0xFFFEFEFE),
        leading: CircleAvatar(
          backgroundColor: Color(0xFFF5F6FA),
          child: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 25),
        child: Column(
          children: [
            Text(
                title,
                style: TextStyle(fontWeight: .w700, fontSize: 28),
            ),
            Expanded(child: body),
          ],
        ),
      ),
      bottomNavigationBar: ElevatedButton(
        
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          minimumSize: Size(375, 75),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(.nan),
          ),
          backgroundColor: Color(0xFF9775FA)
        ),
        child: Text(textButton,style: TextStyle(color: Colors.white,fontSize: 17,fontWeight: .w500),),
      ),
    );
  }
}
