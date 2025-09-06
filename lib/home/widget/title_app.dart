import 'package:flutter/material.dart';

class TitleApp extends StatelessWidget {
  String title;

  TitleApp({required this.title});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 5),
        color: Colors.purple,
        child: Text(
          title,
          style: TextStyle(color: Colors.white, fontSize: 22),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
