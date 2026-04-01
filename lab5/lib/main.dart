import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  List<String> tasks = ['Task 1', 'Task 2'];

  void addTask() {
    setState(() {
      tasks.add('Task ${tasks.length + 1}');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Dynamic Task List'),
        ),

        body: ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                title: Text(tasks[index]),
              ),
            );
          },
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: addTask,
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}