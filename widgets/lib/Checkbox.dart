import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: W08()));
}

class W08 extends StatefulWidget {
  const W08({super.key});

  @override
  State<W08> createState() => _W08State();
}

class _W08State extends State<W08> {
  bool check = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:Checkbox(
          value: check,
          onChanged: (value) {
            setState(() {
              check = value!;
            });
          },
          activeColor: Colors.green,
          checkColor: Colors.blue,
          focusColor: Colors.blue,
          hoverColor: Colors.grey,
          autofocus: false,
          tristate: false,
          splashRadius: 20,
          materialTapTargetSize: MaterialTapTargetSize.padded,
        ),
      ),
    );
  }
}