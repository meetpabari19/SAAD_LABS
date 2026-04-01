import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: W04()));

class W04 extends StatelessWidget {
  const W04({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Card(
          elevation: 4,
          margin: EdgeInsets.all(16),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,

              children:[
                Icon(
                    Icons.star,
                    color: Colors.orange,
                    size: 50),
                SizedBox(height: 10),
                Text(
                  'Example',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}