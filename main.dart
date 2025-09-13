import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/login.dart';
import 'screens/signup.dart';
import 'screens/tasks_screen.dart';
import 'screens/notes_screen.dart';
import 'screens/calendar_screen.dart';
import 'screens/reminders_screen.dart';
import 'screens/sleep_mode_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/music_focus_screen.dart';

void main() {
  runApp(StudyOrganizerApp());
}

class StudyOrganizerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Study Organizer',
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginScreen(),
        '/signup': (context) => SignupScreen(),
        '/': (context) => HomeScreen(),
        '/tasks': (context) => TaskScreen(),
        '/notes': (context) => NotesScreen(),
        '/calendar': (context) => CalendarScreen(),
        '/reminders': (context) => ReminderScreen(),
        '/sleep': (context) => SleepModeScreen(),
        '/profile': (context) => ProfileScreen(),
        '/settings': (context) => SettingScreen(),
        '/music': (context) => MusicFocusScreen(),
      },
    );
  }
}
