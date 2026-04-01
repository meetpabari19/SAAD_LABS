import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:W04(),
    );
  }
}

class W04 extends StatefulWidget {
  const W04({super.key});

  @override
  State<W04> createState() => _W04State();
}

class _W04State extends State<W04> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Icon(
            Icons.home,
            color: Colors.red,
            size: 50.0,
            shadows: [
              Shadow(
                blurRadius: 10.0,
                color: Colors.black,
                offset: Offset(2.0, 2.0),
              ),
            ],
          )
      ),
    );
  }
}

