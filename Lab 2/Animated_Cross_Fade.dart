import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: w05(),
    ),
  );
}

class w05 extends StatefulWidget {
  const w05({super.key});

  @override
  State<w05> createState() => _w05State();
}

class _w05State extends State<w05> {

  bool _bool = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            TextButton(
              onPressed: () {
                setState(() {
                  _bool = !_bool;
                });
              },
              child: const Text(
                'Switch Image',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.blue,
                ),
              ),
            ),

            const SizedBox(height: 20),

            AnimatedCrossFade(
              firstChild: Image.asset(
                'assets/icons/Screenshot 2026-03-04 165425.png',
                width: 300,
              ),
              secondChild: Image.asset(
                'assets/icons/Screenshot 2026-03-04 165558.png',
                width: 300,
              ),
              crossFadeState:
              _bool ? CrossFadeState.showFirst : CrossFadeState.showSecond,
              duration: const Duration(seconds: 1),
            ),
          ],
        ),
      ),
    );
  }
}