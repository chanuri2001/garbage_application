import 'package:flutter/material.dart';

class ImageScreen extends StatelessWidget {
  final String title;
  final String imageName;

  ImageScreen({required this.title, required this.imageName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Image.asset('assets/images/$imageName'),
      ),
    );
  }
}
