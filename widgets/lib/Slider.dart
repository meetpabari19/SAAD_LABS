import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: SliderExample()));

class SliderExample extends StatefulWidget {
  const SliderExample({super.key});
  @override
  State<SliderExample> createState() => _SliderExampleState();
}

class _SliderExampleState extends State<SliderExample> {
  double _val = 10;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Slider(
          value: _val,
          min: 0, max: 100,
          divisions: 10,
          label: _val.round().toString(),
          onChanged: (v) => setState(() => _val = v),
        ),
      ),
    );
  }
}