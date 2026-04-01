import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:FirstScreen(),
    );
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(title:Text("First Screen")),
      body:Center(
        child:ElevatedButton(onPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(builder:(context)=>SecondScreen(
              name:'Meet Pabari',
              age : 19,
            )),
          );
        }, child: Text("Go to Second Screen"))
      )
    );
  }
}

class SecondScreen extends StatelessWidget {
  final String name;
  final int age;
  SecondScreen({required this.name,required this.age});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(title:Text("Second Screen")),
      body:Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Name : $name',
              style: TextStyle(fontSize:22),
            ),
            SizedBox(height:10),
            Text(
              'Age : $age',
              style : TextStyle(fontSize:22),
            ),
            SizedBox(height:20),
            ElevatedButton(onPressed: (){
              Navigator.pop(context);
              }, child: Text("Go Back"))
          ],
        )
      )
    );
  }
}



