import 'package:flutter/material.dart';

class DefaultButtonField extends StatelessWidget {
  String text;
  Function() onPressed;
  Color color;
  DefaultButtonField({
    super.key,
    required this.text,
    required this.onPressed,
    this.color = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: 55,
      child: ElevatedButton(
        onPressed: () {
          // Navigator.pushNamed(context, 'register');
          onPressed();
        },
        style: ElevatedButton.styleFrom(backgroundColor: color),
        child: Text(text, style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
