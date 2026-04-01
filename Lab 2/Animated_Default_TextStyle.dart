import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: W05(),
    ),
  );
}

class W05 extends StatefulWidget {
  const W05({super.key});

  @override
  State<W05> createState() => _W05State();
}

class _W05State extends State<W05> {

  bool _first = true;
  double _fontSize = 60;
  Color _color = Colors.blue;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[

            SizedBox(
              height: 120,
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: TextStyle(
                  fontSize: _fontSize,
                  color: _color,
                  fontWeight: FontWeight.bold,
                ),
                child: const Text("Example"),
              ),
            ),

            const SizedBox(height: 20),

            TextButton(
              onPressed: () {
                setState(() {
                  _fontSize = _first ? 90 : 60;
                  _color = _first ? Colors.red : Colors.blue;
                  _first = !_first;
                });
              },
              child: const Text("Switch"),
            ),
          ],
        ),
      ),
    );
  }
}