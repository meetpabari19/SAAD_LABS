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
      body: Center(
          child:ElevatedButton(
              onPressed: (){
                showDialog(
                  context: context,
                  builder: (context)=>AlertDialog(
                    actions: [
                      TextButton(
                          onPressed: (){
                            Navigator.of(context).pop();
                          }, child: const Text('Close'))
                    ],


                    title: const Text("Flutter App"),
                    contentPadding: EdgeInsets.all(20),
                    content: Text("This is Alert Box"),


                  ),
                );
              },
              child: const Text("Show Alert Dialog")
          )
      ),
    );
  }
}
