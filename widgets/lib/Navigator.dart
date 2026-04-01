import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: NavPage1()));

class NavPage1 extends StatelessWidget {
  const NavPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          child: const Text('Go to Page 2'),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NavPage2())),
        ),
      ),
    );
  }
}

class NavPage2 extends StatelessWidget {
  const NavPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Go Back'),
        ),
      ),
    );
  }
}