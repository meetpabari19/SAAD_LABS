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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.home,
              size: 40,
              color: Colors.blue,
            ),
            SizedBox(height: 20),
            Icon(
              Icons.favorite,
              size: 50,
              color: Colors.red,
            ),
            SizedBox(height: 20),
            Icon(
              Icons.star,
              size: 60,
              color: Colors.black,
            ),
            SizedBox(height: 20),
            Icon(
              Icons.settings,
              size: 70,
              color: Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}