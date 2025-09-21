import 'package:flutter/material.dart';

class PNGScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('PNG Images')),
      body: Center(
        child: Image.asset(
          'assets/png/example.png', // change to your actual PNG filename
          height: 150,
        ),
      ),
    );
  }
}
