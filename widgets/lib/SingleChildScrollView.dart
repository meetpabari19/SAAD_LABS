import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ScrollViewExample()));

class ScrollViewExample extends StatelessWidget {
  const ScrollViewExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: List.generate(30, (i) =>
              Container(height: 50, color: i % 2 == 0 ? Colors.grey[200] : Colors.white,
                  child: Center(child: Text("Scroll Item $i")))
          ),
        ),
      ),
    );
  }
}