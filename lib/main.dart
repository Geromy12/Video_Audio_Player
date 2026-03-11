import 'package:flutter/material.dart';
import 'package:test/screen.dart';

void main(){
  runApp(test());
}

class test extends StatelessWidget {
  const test({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AudioScreen(),
    );
  }
}