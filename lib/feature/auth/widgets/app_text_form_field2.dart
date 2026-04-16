

import 'package:flutter/material.dart';

class AppTextFormField2 extends StatelessWidget {
  const AppTextFormField2({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: TextFormField(
          maxLines: 1,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            contentPadding: EdgeInsets.symmetric(vertical:40)
          ),
        ),
      ),
    );
  }
}
