import 'package:flutter/material.dart';

class SettingScreen extends StatefulWidget {
  @override
  _SettingScreenState createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool _darkMode = false;
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings"), backgroundColor: Colors.green),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text("Dark Mode"),
            value: _darkMode,
            onChanged: (val) {
              setState(() {
                _darkMode = val;
              });
            },
          ),
          SwitchListTile(
            title: Text("Enable Notifications"),
            value: _notifications,
            onChanged: (val) {
              setState(() {
                _notifications = val;
              });
            },
          ),
        ],
      ),
    );
  }
}
