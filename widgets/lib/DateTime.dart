import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: PickersExample()));

class PickersExample extends StatelessWidget {
  const PickersExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () => showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2000), lastDate: DateTime(2100)), child: const Text("Date")),
            ElevatedButton(onPressed: () => showTimePicker(context: context, initialTime: TimeOfDay.now()), child: const Text("Time")),
            ElevatedButton(onPressed: () => showDateRangePicker(context: context, firstDate: DateTime(2020), lastDate: DateTime(2030)), child: const Text("Range")),
          ],
        ),
      ),
    );
  }
}