import 'package:flutter/material.dart';

class TaskScreen extends StatelessWidget {
  final List<Map<String, String>> tasks = [
    {"time": "9:00 AM", "task": "Math Homework"},
    {"time": "11:00 AM", "task": "Science Project"},
    {"time": "2:00 PM", "task": "Read History Notes"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tasks"), backgroundColor: Colors.green),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Icon(Icons.check_box_outline_blank),
              title: Text(tasks[index]['task']!),
              subtitle: Text(tasks[index]['time']!),
            ),
          );
        },
      ),
    );
  }
}
