import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: W03(),
    );
  }
}

class W03 extends StatefulWidget {
  const W03({super.key});

  @override
  State<W03> createState() => _W03State();
}

class _W03State extends State<W03> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(
        child:Image.network(
          'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
          width: 300,
          height: 300,
          fit: BoxFit.cover,
        ),

      ),
    );
  }
}

