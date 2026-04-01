import 'package:flutter/material.dart';
import 'dart:io';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Text1(),
    );
  }
}

class Text1 extends StatefulWidget {
  const Text1({super.key});

  @override
  State<Text1> createState() => _Text1State();
}

class _Text1State extends State<Text1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTJoy0e-zOBqdgLG9JZ8U1IpWknmODudMx4qg&s',
              width: 100,
              height: 100,
            ),

            Image.asset(
              'assets/icons/Screenshot 2026-03-04 165425.png',
              height: 300,
              repeat: ImageRepeat.repeatY,
              scale:1.5
            ),

          ],
        )
      )
    );
  }
}
