import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: RadioExample()));

class RadioExample extends StatefulWidget {
  const RadioExample({super.key});
  @override
  State<RadioExample> createState() => _RadioExampleState();
}

class _RadioExampleState extends State<RadioExample> {
  int _groupVal = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          RadioListTile(title: const Text("A"), value: 1, groupValue: _groupVal, onChanged: (v) => setState(() => _groupVal = v!)),
          RadioListTile(title: const Text("B"), value: 2, groupValue: _groupVal, onChanged: (v) => setState(() => _groupVal = v!)),
        ],
      ),
    );
  }
}