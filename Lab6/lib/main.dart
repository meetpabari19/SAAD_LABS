import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() => runApp(const MaterialApp(home: SimpleHttpLoader()));

class SimpleHttpLoader extends StatefulWidget {
  const SimpleHttpLoader({super.key});

  @override
  State<SimpleHttpLoader> createState() => _SimpleHttpLoaderState();
}

class _SimpleHttpLoaderState extends State<SimpleHttpLoader> {
  List data = [];

  Future<void> loadData() async {
    final response = await http.get(Uri.parse('https://json-placeholder.mock.beeceptor.com/companies'));

    if (response.statusCode == 200) {
      setState(() {
        data = json.decode(response.body);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Data Load')),
      floatingActionButton: FloatingActionButton(
        onPressed: loadData,
        child: const Icon(Icons.download),
      ),
      // 3. Conditional display: Show text if empty, list if full
      body: data.isEmpty
          ? const Center(child: Text('Tap button to load'))
          : ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, i) => ListTile(
          title: Text(data[i]['name']),
          subtitle: Text(data[i]['domain']),
        ),
      ),
    );
  }
}