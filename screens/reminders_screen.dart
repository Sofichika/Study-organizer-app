import 'package:flutter/material.dart';

class ReminderScreen extends StatefulWidget {
  @override
  _ReminderScreenState createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
  final List<String> reminders = [];
  final TextEditingController reminderController = TextEditingController();

  void _addReminder() {
    setState(() {
      reminders.add(reminderController.text);
      reminderController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Reminders"), backgroundColor: Colors.green),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: reminderController,
              decoration: InputDecoration(
                labelText: "Enter Reminder",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              onPressed: _addReminder,
              child: Text("Add Reminder"),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: reminders.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(Icons.notifications),
                    title: Text(reminders[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
