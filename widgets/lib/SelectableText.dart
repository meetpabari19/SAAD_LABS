import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: SelectableTextExample()));

class SelectableTextExample extends StatelessWidget {
  const SelectableTextExample({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: SelectableText(
          'Long press to select and copy this text',
          style: TextStyle(fontSize: 20),
          textAlign: TextAlign.center,
          cursorColor: Colors.blue,
        ),
      ),
    );
  }
}