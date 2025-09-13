import 'package:flutter/material.dart';

class SleepModeScreen extends StatefulWidget {
  @override
  _SleepModeScreenState createState() => _SleepModeScreenState();
}

class _SleepModeScreenState extends State<SleepModeScreen> {
  bool _isSleepModeOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sleep Mode"), backgroundColor: Colors.green),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _isSleepModeOn ? Icons.nightlight_round : Icons.wb_sunny,
              size: 100,
              color: _isSleepModeOn ? Colors.blueGrey : Colors.orange,
            ),
            SizedBox(height: 20),
            Text(
              _isSleepModeOn ? "Sleep Mode Enabled" : "Sleep Mode Disabled",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  _isSleepModeOn = !_isSleepModeOn;
                });
              },
              child: Text(
                _isSleepModeOn ? "Disable Sleep Mode" : "Enable Sleep Mode",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
