import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:W01(),
    );
  }
}

class W01 extends StatefulWidget {
  const W01({super.key});

  @override
  State<W01> createState() => _W01State();
}

class _W01State extends State<W01> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title : Text(
            "This is Example of AppBar",
              style: TextStyle(
                color:Colors.amber,
              ),
        ),
        leading: Icon(Icons.menu),
        actions:[
          Icon(Icons.search),
          SizedBox(width: 10),
          Icon(Icons.home)
        ],
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        toolbarHeight: 80,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.purple],
            ),
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(50)
          )
        ),
        // iconTheme: IconThemeData(
        //   color: Colors.black,
        //   size: 30,
        // ),
      ),
    );
  }
}

