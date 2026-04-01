import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: StudentFormDemo(),
    );
  }
}

class StudentFormDemo extends StatefulWidget {
  const StudentFormDemo({super.key});

  @override
  State<StudentFormDemo> createState() => _StudentFormDemoState();
}

class _StudentFormDemoState extends State<StudentFormDemo> {

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Form"),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            Row(
              children:[
                Expanded(child: Text("Information")),
                Expanded(child: Text("Technology")),
              ],
            ),

            SizedBox(height: 20),

            Text(
              "Student Registration",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            SizedBox(height: 20),

            Form(
              key: _formKey,
              child: Column(
                children: [

                  TextFormField(
                    decoration: InputDecoration(
                      labelText: "Student Name",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter student name";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 10),

                  TextFormField(
                    decoration:  InputDecoration(
                      labelText: "Course",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter course name";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {

                      if (_formKey.currentState!.validate()) {

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Student Form Submitted"),
                          ),
                        );

                      }

                    },
                    child: Text("Register"),
                  ),

                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}