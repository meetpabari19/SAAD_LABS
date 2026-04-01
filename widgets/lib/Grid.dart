import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: GridViewExample()));

class GridViewExample extends StatelessWidget {
  const GridViewExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemCount: 10,
        itemBuilder: (context, index) {
          return GridTile(
            header: GridTileBar(
              backgroundColor: Colors.black45,
              title: Text('Product $index'),
              leading: const Icon(Icons.info),
            ),
            footer: GridTileBar(
              backgroundColor: Colors.blueGrey,
              title: const Text('Add to Cart'),
              trailing: IconButton(icon: const Icon(Icons.add), onPressed: () {}),
            ),
            child: Container(color: Colors.teal[100 * (index % 9)]),
          );
        },
      ),
    );
  }
}