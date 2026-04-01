import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: CheckboxExample()));

class CheckboxExample extends StatefulWidget {
  const CheckboxExample({super.key});
  @override
  State<CheckboxExample> createState() => _CheckboxExampleState();
}

class _CheckboxExampleState extends State<CheckboxExample> {
  bool _val = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CheckboxListTile(
          title: const Text("Enable Notifications"),
          value: _val,
          onChanged: (v) => setState(() => _val = v!),
          activeColor: Colors.deepPurple,
        ),
      ),
    );
  }
}