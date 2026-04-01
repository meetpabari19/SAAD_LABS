import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: W05(),
    ),
  );
}

class W05 extends StatefulWidget {
  const W05({super.key});

  @override
  State<W05> createState() => _W05State();
}

class _W05State extends State<W05>  {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("App"),
        centerTitle: true,
        actions: <Widget>[
          IconButton(
            icon : Icon(Icons.notifications),
            onPressed:(){},
          )
        ],
        backgroundColor: Colors.orangeAccent,
        leading: IconButton(
          icon:Icon(Icons.menu),
          onPressed:(){},
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(25),
            bottomRight: Radius.circular(25),
          )

        )
      ),
    );
  }
}