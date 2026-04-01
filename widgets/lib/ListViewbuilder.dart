import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ListViewBuilderExample()));

class ListViewBuilderExample extends StatelessWidget {
  const ListViewBuilderExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: 50,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('Item $index'),
            subtitle: Text('Subtitle for item $index'),
            onTap: () => print('Tapped $index'),
          );
        },
      ),
    );
  }
}