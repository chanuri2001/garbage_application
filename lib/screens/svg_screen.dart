import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SVGScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SVG Images')),
      body: Center(
        child: SvgPicture.asset(
          'assets/svg/example.svg', // change to your actual SVG filename
          height: 150,
        ),
      ),
    );
  }
}
