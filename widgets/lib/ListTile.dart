import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:W06(),
    );
  }
}

class W06 extends StatefulWidget {
  const W06({super.key});

  @override
  State<W06> createState() => _W06State();
}

class _W06State extends State<W06> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ListTile(
            title: Text("Example"),
            focusColor: Colors.amber,
          )
        ],
      )
    );
  }
}

