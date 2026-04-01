import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home:W02(),
    );
  }
}

class W02 extends StatefulWidget {
  const W02({super.key});

  @override
  State<W02> createState() => _W02State();
}

class _W02State extends State<W02> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(
        child:Text(
          "Hello World Hello World Hello World Hello World",
          style: TextStyle(
           color: Colors.blue,
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
            fontSize: 30
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textScaler: TextScaler.linear(1),
          textAlign: TextAlign.center,
        )
      ),
    );
  }
}

