import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ReorderableExample()));

class ReorderableExample extends StatefulWidget {
  const ReorderableExample({super.key});
  @override
  State<ReorderableExample> createState() => _ReorderableExampleState();
}

class _ReorderableExampleState extends State<ReorderableExample> {
  final List<int> _items = List.generate(5, (index) => index);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ReorderableListView(
        children: _items.map((i) => ListTile(key: ValueKey(i), title: Text("Item $i"))).toList(),
        onReorder: (oldIdx, newIdx) {
          setState(() {
            if (newIdx > oldIdx) newIdx -= 1;
            final int item = _items.removeAt(oldIdx);
            _items.insert(newIdx, item);
          });
        },
      ),
    );
  }
}