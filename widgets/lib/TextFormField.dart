import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: FormFieldExample()));

class FormFieldExample extends StatelessWidget {
  const FormFieldExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: TextFormField(
          decoration: const InputDecoration(
            labelText: 'Username',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.person),
          ),
          onChanged: (v) => print(v),
        ),
      ),
    );
  }
}