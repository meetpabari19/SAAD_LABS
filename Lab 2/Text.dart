import 'package:flutter/material.dart';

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
        child: Text("Hello" ,
            style: TextStyle(
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.bold,
          letterSpacing: 4,
          color: Colors.blue
        )),


      )
    );
  }
}
