import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: w02(),
    );
  }
}


class w02 extends StatelessWidget {
  const w02({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AboutListTile Example")),
      body: const Center(
        child: AboutListTile(
          icon: Icon(Icons.info),
          applicationIcon: FlutterLogo(),
          applicationName: "Flutter App",
          applicationVersion: "v 1.0.0",
          aboutBoxChildren: [
            Text("Created by About Box Children"),
          ],
        ),
      ),
    );
  }
}
